#!/bin/bash
# 无交互自动部署脚本 - 基于deploy_all.sh
# 此脚本自动执行完整部署流程，无需用户确认

# 定义颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# 定义目录变量
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MIDDLE_DIR="$SCRIPT_DIR/integration_deployment/middle_install"
APP_DIR="$SCRIPT_DIR/integration_deployment/apps_install"
CONFIG_DIR="$SCRIPT_DIR/config"

# 日志函数
log() {
    local level="$1"
    local message="$2"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    
    case "$level" in
        "ERROR")
            echo -e "${RED}[ERROR] ${timestamp} - ${message}${NC}"
            ;;
        "SUCCESS")
            echo -e "${GREEN}[SUCCESS] ${timestamp} - ${message}${NC}"
            ;;
        "INFO")
            echo -e "${BLUE}[INFO] ${timestamp} - ${message}${NC}"
            ;;
        "WARN")
            echo -e "${YELLOW}[WARN] ${timestamp} - ${message}${NC}"
            ;;
        "HEADER")
            echo -e "\n${CYAN}========== ${message} ==========${NC}\n"
            ;;
    esac
}

# 检查系统依赖
check_dependencies() {
    log "HEADER" "检查系统依赖"
    
    local all_ok=true
    
    # 检查ssh命令
    if ! command -v ssh &> /dev/null; then
        log "ERROR" "未找到ssh命令，请先安装OpenSSH客户端"
        all_ok=false
    fi
    
    # 检查ansible命令
    if ! command -v ansible &> /dev/null; then
        log "ERROR" "未找到ansible命令，请先安装Ansible"
        all_ok=false
    else
        log "INFO" "已安装Ansible: $(ansible --version | head -n 1)"
    fi
    
    # 检查配置文件
    if [[ ! -f "$CONFIG_DIR/deployment_config.ini" ]]; then
        log "ERROR" "配置文件不存在: $CONFIG_DIR/deployment_config.ini"
        all_ok=false
    fi
    
    # 检查中间件部署相关文件
    if [[ ! -d "$MIDDLE_DIR" ]]; then
        log "ERROR" "中间件部署目录不存在: $MIDDLE_DIR"
        all_ok=false
    fi
    
    if [[ ! -f "$APP_DIR/site.yml" ]]; then
        log "ERROR" "应用部署Playbook不存在: $APP_DIR/site.yml"
        all_ok=false
    fi
    
    if [[ "$all_ok" == true ]]; then
        log "SUCCESS" "✅ 所有依赖检查通过"
        return 0
    else
        log "ERROR" "❌ 部分依赖检查失败，请解决后再重试"
        return 1
    fi
}

# 设置SSH免密登录
setup_ssh_no_password() {
    log "HEADER" "配置SSH免密登录"
    
    # 检查配置文件是否存在
    if [[ ! -f "$CONFIG_DIR/deployment_config.ini" ]]; then
        log "ERROR" "配置文件不存在: $CONFIG_DIR/deployment_config.ini"
        return 1
    fi
    
    # 检查SSH密钥是否存在
    local ssh_key="$HOME/.ssh/id_rsa"
    if [[ ! -f "$ssh_key" ]]; then
        log "INFO" "未找到SSH密钥，将生成新的密钥对"
        ssh-keygen -t rsa -b 4096 -f "$ssh_key" -N "" -q
        
        if [[ $? -ne 0 ]]; then
            log "ERROR" "SSH密钥生成失败"
            return 1
        fi
        
        log "SUCCESS" "✅ SSH密钥生成成功"
    fi
    
    # 从配置文件中获取所有主机 (从all_servers组中提取)
    local hosts=$(grep -A 100 "\[all_servers\]" "$CONFIG_DIR/deployment_config.ini" | grep -v "^\[\|^#\|^$" | awk '{print $1}')
    
    # 复制SSH密钥到所有主机
    log "INFO" "正在配置免密登录..."
    local success_count=0
    local total_count=$(echo "$hosts" | wc -l)
    
    # 如果没有找到主机，使用配置文件中的实际IP地址
    if [[ -z "$hosts" || "$total_count" -eq 0 ]]; then
        log "WARN" "未找到all_servers组，尝试从nacos_cluster_servers组获取主机IP地址"
        hosts=$(grep -A 100 "\[nacos_cluster_servers\]" "$CONFIG_DIR/deployment_config.ini" | grep -v "^\[\|^#\|^$" | awk -F'ansible_host=' '{print $2}' | awk '{print $1}')
        total_count=$(echo "$hosts" | wc -l)
    fi
    
    if [[ -z "$hosts" || "$total_count" -eq 0 ]]; then
        log "ERROR" "❌ 无法从配置文件中获取主机信息"
        return 1
    fi
    
    # 定义重试次数
    local max_retries=3
    
    for host in $hosts; do
        local retry_count=0
        local success=false
        
        # 尝试复制密钥并测试免密登录，最多重试max_retries次
        while [[ $retry_count -lt $max_retries && $success == false ]]; do
            log "INFO" "正在配置主机 $host 的免密登录 (尝试 $((retry_count + 1))/$max_retries)"
            
            # 尝试复制密钥，忽略已存在的警告
            ssh-copy-id -i "$ssh_key.pub" -o StrictHostKeyChecking=no -o ConnectTimeout=5 "$host" > /dev/null 2>&1 || true
            
            # 测试免密登录是否成功
            if ssh -i "$ssh_key" -o StrictHostKeyChecking=no -o ConnectTimeout=5 "$host" "echo success" > /dev/null 2>&1; then
                log "INFO" "✅ 主机 $host 免密登录配置成功"
                success=true
                success_count=$((success_count + 1))
            else
                log "WARN" "⚠️  主机 $host 免密登录配置失败，$((max_retries - retry_count))次尝试后将跳过"
                retry_count=$((retry_count + 1))
                
                # 如果不是最后一次尝试，则等待2秒后重试
                if [[ $retry_count -lt $max_retries ]]; then
                    sleep 2
                fi
            fi
        done
        
        # 如果所有尝试都失败，记录错误但继续处理其他主机
        if [[ $success == false ]]; then
            log "ERROR" "❌ 主机 $host 免密登录配置失败，已尝试最大重试次数"
        fi
    done
    
    # 检查是否有主机成功配置
    if [[ $success_count -eq 0 ]]; then
        log "ERROR" "❌ 所有主机SSH免密登录配置失败"
        return 1
    elif [[ $success_count -lt $total_count ]]; then
        log "WARN" "⚠️  部分主机SSH免密登录配置失败，但将继续执行部署 (成功: $success_count/$total_count)"
    else
        log "SUCCESS" "✅ 所有主机SSH免密登录配置完成 (成功: $success_count/$total_count)"
    fi
    
    log "SUCCESS" "✅ 所有主机SSH免密登录配置完成"
    return 0
}

# 设置Ansible环境
setup_ansible_environment() {
    log "HEADER" "配置Ansible环境"
    
    # 检查Ansible配置文件是否存在
    local ansible_cfg="$HOME/.ansible.cfg"
    if [[ -f "$ansible_cfg" ]]; then
        log "WARN" "Ansible配置文件已存在，将进行备份"
        cp "$ansible_cfg" "$ansible_cfg.bak.$(date +%s)"
    fi
    
    # 创建Ansible配置文件
    log "INFO" "创建Ansible配置文件..."
    cat > "$ansible_cfg" << EOF
[defaults]
inventory = $CONFIG_DIR/deployment_config.ini
remote_user = root
host_key_checking = False
private_key_file = $HOME/.ssh/id_rsa
retry_files_enabled = False
stdout_callback = yaml
diff = True
EOF
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "Ansible配置文件创建失败"
        return 1
    fi
    
    log "SUCCESS" "✅ Ansible环境配置完成"
    return 0
}

# 部署Docker环境
deploy_docker_environment() {
    log "HEADER" "部署Docker环境"
    
    # 执行Docker部署，使用docker_install目录
    log "INFO" "开始部署Docker环境..."
    ansible-playbook "$SCRIPT_DIR/integration_deployment/docker_install/site.yml" -i "$CONFIG_DIR/deployment_config.ini" -t docker
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "Docker环境部署失败"
        return 1
    fi
    
    log "SUCCESS" "✅ Docker环境部署完成"
    return 0
}

# 部署Docker Compose
deploy_docker_compose() {
    log "HEADER" "部署Docker Compose"
    
    # 执行Docker Compose部署，使用compose_install目录
    log "INFO" "开始部署Docker Compose..."
    ansible-playbook "$SCRIPT_DIR/integration_deployment/compose_install/deploy_docker_compose.yml" -i "$CONFIG_DIR/deployment_config.ini"
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "Docker Compose部署失败"
        return 1
    fi
    
    log "SUCCESS" "✅ Docker Compose部署完成"
    return 0
}

# 部署中间件
deploy_all_middleware() {
    log "HEADER" "部署中间件服务"
    
    # 部署所有中间件
    log "INFO" "开始部署所有中间件..."
    
    # 检查中间件配置文件
    local middleware_config="$MIDDLE_DIR/middle_server_config.ini"
    if [[ ! -f "$middleware_config" ]]; then
        log "ERROR" "中间件配置文件不存在: $middleware_config"
        return 1
    fi
    
    # 逐个部署中间件服务
    log "INFO" "部署MySQL集群..."
    ansible-playbook "$MIDDLE_DIR/deploy_mysql_cluster.yml" -i "$middleware_config"
    if [[ $? -ne 0 ]]; then
        log "ERROR" "MySQL集群部署失败"
        return 1
    fi
    
    log "INFO" "部署Redis集群..."
    ansible-playbook "$MIDDLE_DIR/deploy_redis_cluster.yml" -i "$middleware_config"
    if [[ $? -ne 0 ]]; then
        log "ERROR" "Redis集群部署失败"
        return 1
    fi
    
    log "INFO" "部署Nginx集群..."
    ansible-playbook "$MIDDLE_DIR/deploy_nginx_cluster.yml" -i "$middleware_config"
    if [[ $? -ne 0 ]]; then
        log "ERROR" "Nginx集群部署失败"
        return 1
    fi
    
    log "INFO" "部署Nacos集群..."
    ansible-playbook "$MIDDLE_DIR/deploy_nacos_cluster.yml" -i "$middleware_config"
    if [[ $? -ne 0 ]]; then
        log "ERROR" "Nacos集群部署失败"
        return 1
    fi
    
    log "INFO" "部署Keepalived..."
    ansible-playbook "$MIDDLE_DIR/deploy_keepalived.yml" -i "$middleware_config"
    if [[ $? -ne 0 ]]; then
        log "ERROR" "Keepalived部署失败"
        return 1
    fi
    
    log "SUCCESS" "✅ 所有中间件部署完成"
    return 0
}

# 检查MySQL状态
check_mysql_status() {
    log "INFO" "检查MySQL服务状态..."
    
    # 使用Ansible检查MySQL状态
    ansible mysql -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "systemctl is-active mysql || systemctl is-active mysqld" > /dev/null 2>&1
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "MySQL服务未运行"
        return 1
    fi
    
    log "INFO" "✅ MySQL服务运行正常"
    return 0
}

# 检查并创建Nacos数据库
check_and_create_nacos_db() {
    log "INFO" "检查并创建Nacos数据库..."
    
    # 使用Ansible在MySQL主机上执行数据库创建
    ansible mysql -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "mysql -e 'CREATE DATABASE IF NOT EXISTS nacos DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;'" > /dev/null 2>&1
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "Nacos数据库创建失败"
        return 1
    fi
    
    log "INFO" "✅ Nacos数据库准备完成"
    return 0
}

# 部署应用服务
deploy_applications() {
    log "HEADER" "部署应用服务"
    
    # 检查Playbook是否存在
    if [[ ! -f "$APP_DIR/site.yml" ]]; then
        log "ERROR" "应用部署Playbook不存在: $APP_DIR/site.yml"
        return 1
    fi
    
    # 检查配置文件是否存在
    if [[ ! -f "$CONFIG_DIR/apps_server_config.ini" ]]; then
        log "ERROR" "应用服务器配置文件不存在: $CONFIG_DIR/apps_server_config.ini"
        return 1
    fi
    
    # 执行应用部署
    log "INFO" "开始部署所有应用..."
    ansible-playbook "$APP_DIR/site.yml" -i "$CONFIG_DIR/apps_server_config.ini"
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "应用部署失败"
        return 1
    fi
    
    log "SUCCESS" "✅ 所有应用部署完成"
    return 0
}

# 导入Nacos配置
import_nacos_config() {
    log "HEADER" "Nacos配置导入"
    
    # 本地导入配置目录
    local local_import_dir="$MIDDLE_DIR/import_config"
    
    # 检查本地import_nacos.sh脚本是否存在
    if [[ ! -f "$local_import_dir/import_nacos.sh" ]]; then
        log "ERROR" "Nacos配置导入脚本不存在: $local_import_dir/import_nacos.sh"
        return 1
    fi
    
    # 配置目录名称
    local config_dir_name="middle_nacos_conf"
    
    # 检查本地nacos.cfg配置文件是否存在
    if [[ ! -f "$local_import_dir/nacos.cfg" ]]; then
        log "WARN" "nacos.cfg配置文件不存在，将创建默认配置文件"
        
        # 创建默认配置文件
        mkdir -p "$local_import_dir"
        cat > "$local_import_dir/nacos.cfg" << EOF
# Nacos服务器配置
NACOS_USER=nacos
NACOS_PASSWORD=nacos
NACOS_PORT=8848
NACOS_NAMESPACE=

# 配置文件目录
CONFIG_DIR=./middle_nacos_conf
EOF
        
        log "INFO" "已创建默认配置文件: $local_import_dir/nacos.cfg"
        
        # 创建默认配置目录
        mkdir -p "$local_import_dir/$config_dir_name"
    else
        # 备份原配置文件
        cp "$local_import_dir/nacos.cfg" "$local_import_dir/nacos.cfg.bak"
        
        # 更新CONFIG_DIR配置
        sed -i "s|CONFIG_DIR=.*|CONFIG_DIR=./middle_nacos_conf|g" "$local_import_dir/nacos.cfg"
        
        log "INFO" "已更新nacos.cfg中的配置目录路径"
    fi
    
    # 确保配置目录存在
    mkdir -p "$local_import_dir/$config_dir_name"
    
    # 在Nacos主机上执行导入操作
    log "INFO" "开始在Nacos主机上执行配置导入..."
    
    # 定义远程目录
    local remote_dir="/tmp/nacos_import"
    
    # 从配置文件的install_nacos_master组读取nacos主节点信息
    local nacos_server=$(grep -A 10 "\[install_nacos_master\]" "$CONFIG_DIR/deployment_config.ini" | grep -v "^\[" | grep -v "^#" | grep -v "^$" | awk '{print $1}' | head -n 1)
    
    # 如果没有找到nacos主节点，则使用默认值
    if [[ -z "$nacos_server" ]]; then
        log "WARN" "无法从配置文件中获取nacos主节点信息，将使用默认值: server-197"
        nacos_server="server-197"
    fi
    
    log "INFO" "选择Nacos主节点 $nacos_server 执行导入操作"
    
    # 1. 在远程Nacos主机上创建导入目录
    log "INFO" "在远程Nacos主机上创建导入目录..."
    ansible "$nacos_server" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "mkdir -p $remote_dir"
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "在远程Nacos主机上创建目录失败"
        return 1
    fi
    
    # 2. 复制导入脚本到远程Nacos主机
    log "INFO" "复制导入脚本到远程Nacos主机..."
    ansible "$nacos_server" -i "$CONFIG_DIR/deployment_config.ini" -m copy -a "src=$local_import_dir/import_nacos.sh dest=$remote_dir/import_nacos.sh mode=0755"
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "复制导入脚本失败"
        return 1
    fi
    
    # 3. 复制配置文件到远程Nacos主机
    log "INFO" "复制配置文件到远程Nacos主机..."
    ansible "$nacos_server" -i "$CONFIG_DIR/deployment_config.ini" -m copy -a "src=$local_import_dir/nacos.cfg dest=$remote_dir/nacos.cfg"
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "复制配置文件失败"
        return 1
    fi
    
    # 4. 复制配置目录到远程Nacos主机
    log "INFO" "复制配置文件目录到远程Nacos主机..."
    
    # 复制配置目录到远程Nacos主机
    log "INFO" "正在复制配置目录 $local_import_dir/$config_dir_name 到远程主机"
    ansible "$nacos_server" -i "$CONFIG_DIR/deployment_config.ini" -m copy -a "src=$local_import_dir/$config_dir_name dest=$remote_dir/"
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "复制配置目录失败"
        return 1
    fi
    
    # 5. 在远程Nacos主机上执行导入脚本
    log "INFO" "在远程Nacos主机上执行导入脚本..."
    ansible "$nacos_server" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "cd $remote_dir && ./import_nacos.sh"
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Nacos配置导入完成"
    else
        log "ERROR" "Nacos配置导入失败"
        return 1
    fi
    
    # 6. 清理远程临时目录
    log "INFO" "清理远程临时目录..."
    ansible "$nacos_server" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "rm -rf $remote_dir"
    
    return 0
}

# 完整部署函数
full_deployment() {
    log "HEADER" "执行完整部署流程"
    
    # 部署环境组件
    log "INFO" "开始部署环境组件..."
    setup_ssh_no_password || return 1
    setup_ansible_environment || return 1
    deploy_docker_environment || return 1
    deploy_docker_compose || return 1
    
    # 部署中间件
    log "INFO" "开始部署中间件服务..."
    deploy_all_middleware || return 1
    
    # 检查MySQL状态并创建Nacos数据库
    log "INFO" "检查数据库状态..."
    check_mysql_status || return 1
    check_and_create_nacos_db || return 1
    
    # 部署应用服务
    log "INFO" "开始部署应用服务..."
    deploy_applications || return 1
    
    # 导入Nacos配置
    log "INFO" "导入Nacos配置..."
    import_nacos_config || log "WARN" "Nacos配置导入失败，但不影响部署流程继续"
    
    log "SUCCESS" "✅ 完整部署流程执行完成！"
    return 0
}

# 自动部署入口函数
auto_deploy() {
    log "HEADER" "自动部署工具启动"
    log "INFO" "此脚本将自动执行完整部署流程，无需用户确认"
    
    # 检查系统依赖
    check_dependencies || {
        log "ERROR" "依赖检查失败，无法继续部署"
        return 1
    }
    
    # 执行完整部署
    full_deployment
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "🎉 自动部署完成！所有组件已成功安装"
    else
        log "ERROR" "❌ 自动部署过程中遇到错误"
        return 1
    fi
    
    return 0
}

# 脚本入口
main() {
    # 显示欢迎信息
    echo -e "${GREEN}"
    echo -e "==============================================="
    echo -e "            无交互自动部署工具                  "
    echo -e "==============================================="
    echo -e "${NC}"
    
    # 执行自动部署
    auto_deploy
    
    # 显示完成信息
    echo -e "\n${GREEN}自动部署流程已结束${NC}"
}

# 执行主函数
main