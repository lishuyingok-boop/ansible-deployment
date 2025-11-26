#!/bin/bash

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
    exit 1
fi

# 检查config目录是否存在
if [ ! -d "$CONFIG_DIR" ]; then
    echo "错误: 配置目录 $CONFIG_DIR 不存在!"
    exit 1
fi

# 获取宿主机IP地址
HOST_IP=$(hostname -I | awk '{print $1}')
if [ -z "$HOST_IP" ]; then
    HOST_IP=$(ip route get 1 | awk '{print $7; exit}')
fi
if [ -z "$HOST_IP" ]; then
    HOST_IP=$(ifconfig | grep 'inet ' | grep -v '127.0.0.1' | awk '{print $2}' | head -n 1)
fi

if [ -z "$HOST_IP" ]; then
    echo "错误: 无法获取宿主机IP地址!"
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

# 尝试获取访问令牌（token）
echo "尝试登录Nacos获取访问令牌..."
login_response=$(curl -s -X POST "$NACOS_LOGIN_URL" \
    -H "Content-Type: application/x-www-form-urlencoded" \
    -d "username=$NACOS_USER&password=$NACOS_PASSWORD")

# 提取accessToken
access_token=$(echo "$login_response" | grep -o '"accessToken":"[^"]*' | cut -d'"' -f4)

if [ -z "$access_token" ]; then
    echo "错误: 登录失败，无法获取访问令牌"
    echo "登录响应: $login_response"
    
    # 尝试直接使用用户名密码进行认证（备用方案）
    echo "尝试使用基本认证方式..."
    auth_method="basic"
else
    echo "登录成功，获取到访问令牌"
    auth_method="token"
fi

# 检查目录中是否有yaml文件
if [ -z "$(ls -A "$CONFIG_DIR"/*.yaml 2>/dev/null)" ]; then
    echo "警告: 配置目录 $CONFIG_DIR 中未找到任何yaml配置文件!"
    echo "请确保在 $CONFIG_DIR 目录下放置了需要导入的yaml配置文件。"
    echo "配置文件导入操作已完成 (实际未导入任何文件)!"
    exit 0
fi

# 遍历目录下的所有yaml文件并导入
echo "开始导入配置文件到Nacos..."
imported_count=0
for file in "$CONFIG_DIR"/*.yaml; do
    if [ -f "$file" ]; then
        imported_count=$((imported_count + 1))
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
                -w "%{http_code}" -o /tmp/nacos_response.txt)
        else
            # 使用基本认证
            response=$(curl -s -X POST "$NACOS_CONFIG_URL" \
                -u "$NACOS_USER:$NACOS_PASSWORD" \
                -H "Content-Type: application/x-www-form-urlencoded" \
                -d "dataId=$dataId&group=$group&namespaceId=$NACOS_NAMESPACE&content=$content&type=yaml" \
                -w "%{http_code}" -o /tmp/nacos_response.txt)
        fi
        
        response_body=$(cat /tmp/nacos_response.txt)
        
        if [ "$response" -eq 200 ] && [ "$response_body" = "true" ]; then
            echo "成功导入: $filename"
        else
            echo "失败导入: $filename，HTTP状态码: $response，响应内容: $response_body"
        fi
        
        rm -f /tmp/nacos_response.txt
    fi
done

echo "配置文件导入操作完成! 共处理了 $imported_count 个配置文件。"

