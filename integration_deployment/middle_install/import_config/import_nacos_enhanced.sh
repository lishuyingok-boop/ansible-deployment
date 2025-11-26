#!/bin/bash

# 改进的Nacos配置导入脚本 - 增强错误处理和诊断
# 用于解决认证和连接问题

# 检查配置文件是否存在
if [ ! -f "./nacos.cfg" ]; then
    echo "错误: 配置文件 nacos.cfg 不存在!"
    exit 1
fi

# 加载配置文件
source ./nacos.cfg

# 验证必要的配置参数
if [ -z "$NACOS_USER" ] || [ -z "$NACOS_PASSWORD" ] || [ -z "$CONFIG_DIR" ]; then
    echo "错误: nacos.cfg 中存在未配置的必要参数!"
    echo "当前配置:"
    echo "  NACOS_USER: ${NACOS_USER:-未设置}"
    echo "  NACOS_PASSWORD: ${NACOS_PASSWORD:-未设置}"
    echo "  CONFIG_DIR: ${CONFIG_DIR:-未设置}"
    exit 1
fi

# 检查config目录是否存在
if [ ! -d "$CONFIG_DIR" ]; then
    echo "错误: 配置目录 $CONFIG_DIR 不存在!"
    exit 1
fi

# 获取宿主机IP地址
echo "正在获取宿主机IP地址..."
HOST_IP=$(hostname -I | awk '{print $1}')
if [ -z "$HOST_IP" ]; then
    HOST_IP=$(ip route get 1 | awk '{print $7; exit}')
fi
if [ -z "$HOST_IP" ]; then
    HOST_IP=$(ifconfig | grep 'inet ' | grep -v '127.0.0.1' | awk '{print $2}' | head -n 1)
fi

if [ -z "$HOST_IP" ]; then
    echo "错误: 无法获取宿主机IP地址!"
    echo "诊断信息:"
    echo "  hostname -I: $(hostname -I 2>/dev/null || echo '失败')"
    echo "  ip route: $(ip route get 1 2>/dev/null || echo '失败')"
    echo "  ifconfig: $(ifconfig 2>/dev/null | grep 'inet ' || echo '失败')"
    exit 1
fi

echo "获取到宿主机IP: $HOST_IP"

# 设置Nacos端口，默认8848
NACOS_PORT=${NACOS_PORT:-8848}

# 构建完整的Nacos URL
NACOS_BASE_URL="http://$HOST_IP:$NACOS_PORT/nacos"
NACOS_CONFIG_URL="$NACOS_BASE_URL/v1/cs/configs"
NACOS_LOGIN_URL="$NACOS_BASE_URL/v1/auth/login"

echo "Nacos基础地址: $NACOS_BASE_URL"

# 测试Nacos服务连通性
echo "正在测试Nacos服务连通性..."
curl_test=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 10 "http://$HOST_IP:$NACOS_PORT/nacos/v1/console/health/readiness" 2>/dev/null || echo "000")

if [ "$curl_test" != "200" ]; then
    echo "警告: Nacos服务健康检查失败 (HTTP状态码: $curl_test)"
    echo "尝试直接访问Nacos主页..."
    curl_home=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 10 "http://$HOST_IP:$NACOS_PORT/nacos/" 2>/dev/null || echo "000")
    echo "Nacos主页状态码: $curl_home"
    
    if [ "$curl_home" != "200" ]; then
        echo "错误: Nacos服务可能未启动或无法访问"
        echo "请检查:"
        echo "  1. Nacos服务状态: systemctl status nacos"
        echo "  2. 端口监听: netstat -tulpn | grep $NACOS_PORT"
        echo "  3. 防火墙设置: firewall-cmd --list-all"
        echo "  4. 手动访问测试: curl http://$HOST_IP:$NACOS_PORT/nacos/"
    fi
else
    echo "✓ Nacos服务连通性正常"
fi

# 尝试获取访问令牌（token）
echo "正在尝试登录Nacos获取访问令牌..."
login_response=$(curl -s -X POST "$NACOS_LOGIN_URL" \
    -H "Content-Type: application/x-www-form-urlencoded" \
    -d "username=$NACOS_USER&password=$NACOS_PASSWORD" \
    -w "\nHTTP_CODE:%{http_code}" 2>/dev/null)

# 提取HTTP状态码和响应内容
http_code=$(echo "$login_response" | grep "HTTP_CODE:" | cut -d: -f2)
response_content=$(echo "$login_response" | grep -v "HTTP_CODE:")

echo "登录响应 HTTP状态码: $http_code"
echo "登录响应内容: $response_content"

# 提取accessToken
access_token=$(echo "$response_content" | grep -o '"accessToken":"[^"]*' | cut -d'"' -f4)

if [ -z "$access_token" ]; then
    echo "错误: 登录失败，无法获取访问令牌"
    
    # 根据HTTP状态码提供不同的建议
    case $http_code in
        401)
            echo "原因: 用户名或密码错误 (HTTP 401)"
            ;;
        404)
            echo "原因: 认证接口不存在 (HTTP 404)"
            ;;
        000)
            echo "原因: 无法连接到Nacos服务"
            ;;
        *)
            echo "原因: 未知错误 (HTTP $http_code)"
            ;;
    esac
    
    # 尝试基本认证
    echo "尝试使用基本认证方式..."
    auth_method="basic"
else
    echo "✓ 登录成功，获取到访问令牌"
    auth_method="token"
fi

# 遍历目录下的所有yaml文件并导入
echo "开始导入配置文件到Nacos..."

# 检查配置文件目录
config_files=$(find "$CONFIG_DIR" -name "*.yaml" -type f 2>/dev/null)
if [ -z "$config_files" ]; then
    echo "警告: 在目录 $CONFIG_DIR 中未找到 .yaml 文件"
    echo "目录内容:"
    ls -la "$CONFIG_DIR" 2>/dev/null || echo "无法列出目录内容"
    exit 1
fi

file_count=0
success_count=0
fail_count=0

for file in $config_files; do
    if [ -f "$file" ]; then
        file_count=$((file_count + 1))
        filename=$(basename "$file")
        dataId="${filename%-test.yaml}"
        group="DEFAULT_GROUP" # 配置默认组名称
        content=$(cat "$file" | perl -p -e 's/([^a-zA-Z0-9_.~-])/sprintf("%%%02X", ord($1))/ge')
        
        echo "正在导入 $filename (dataId: $dataId, group: $group)..."
        
        # 根据认证方式选择不同的请求头
        if [ "$auth_method" = "token" ]; then
            # 使用token认证
            response=$(curl -s -X POST "$NACOS_CONFIG_URL" \
                -H "Authorization: Bearer $access_token" \
                -H "Content-Type: application/x-www-form-urlencoded" \
                -d "dataId=$dataId&group=$group&namespaceId=$NACOS_NAMESPACE&content=$content&type=yaml" \
                -w "%{http_code}" -o /tmp/nacos_response.txt 2>/dev/null)
        else
            # 使用基本认证
            response=$(curl -s -X POST "$NACOS_CONFIG_URL" \
                -u "$NACOS_USER:$NACOS_PASSWORD" \
                -H "Content-Type: application/x-www-form-urlencoded" \
                -d "dataId=$dataId&group=$group&namespaceId=$NACOS_NAMESPACE&content=$content&type=yaml" \
                -w "%{http_code}" -o /tmp/nacos_response.txt 2>/dev/null)
        fi
        
        response_body=$(cat /tmp/nacos_response.txt 2>/dev/null || echo "无响应")
        
        if [ "$response" -eq 200 ] && [ "$response_body" = "true" ]; then
            echo "✓ 成功导入: $filename"
            success_count=$((success_count + 1))
        else
            echo "✗ 失败导入: $filename"
            echo "  HTTP状态码: $response"
            echo "  响应内容: $response_body"
            fail_count=$((fail_count + 1))
        fi
        
        rm -f /tmp/nacos_response.txt
    fi
done

# 显示最终结果
echo ""
echo "=============================================="
echo "配置文件导入操作完成!"
echo "=============================================="
echo "扫描文件总数: $file_count"
echo "成功导入数量: $success_count"
echo "失败导入数量: $fail_count"
echo "成功率: $(( file_count > 0 ? (success_count * 100 / file_count) : 0 ))%"

if [ $fail_count -gt 0 ]; then
    echo ""
    echo "失败的配置文件可能的原因:"
    echo "1. dataId冲突（已存在相同名称的配置）"
    echo "2. 权限不足（用户无权限修改该配置）"
    echo "3. 配置格式错误"
    echo "4. 网络连接问题"
    exit 1
else
    echo "✓ 所有配置文件导入成功!"
    exit 0
fi