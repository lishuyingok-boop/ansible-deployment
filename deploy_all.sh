#!/bin/bash

##############################################################################
# 爱通行企业级微服务架构一键部署脚本
# 统一自动化部署平台 - 菜单式交互界面
##############################################################################

set -e  # 出错时立即退出

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# 脚本路径
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLOSED_LOGIN_DIR="$SCRIPT_DIR/closed_login"
ANSIBLE_DIR="$SCRIPT_DIR/integration_deployment/ansible_install"
DOCKER_DIR="$SCRIPT_DIR/integration_deployment/docker_install"
COMPOSE_DIR="$SCRIPT_DIR/integration_deployment/compose_install"
MIDDLE_DIR="$SCRIPT_DIR/integration_deployment/middle_install"
APPS_DIR="$SCRIPT_DIR/integration_deployment/apps_install"
CONFIG_DIR="$SCRIPT_DIR/config"

# 日志文件
LOG_DIR="$SCRIPT_DIR"
LOG_FILE="$LOG_DIR/logs/deployment_$(date +%Y%m%d_%H%M%S).log"

# 创建日志目录
mkdir -p "$SCRIPT_DIR/logs"

##############################################################################
# 日志函数
##############################################################################
log() {
    local level="$1"
    shift
    local message="$*"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    
    case "$level" in
        "INFO")
            echo -e "${GREEN}[INFO]${NC} $message" | tee -a "$LOG_FILE"
            ;;
        "WARN")
            echo -e "${YELLOW}[WARN]${NC} $message" | tee -a "$LOG_FILE"
            ;;
        "ERROR")
            echo -e "${RED}[ERROR]${NC} $message" | tee -a "$LOG_FILE"
            ;;
        "SUCCESS")
            echo -e "${GREEN}[SUCCESS]${NC} $message" | tee -a "$LOG_FILE"
            ;;
        "HEADER")
            echo -e "${PURPLE}================================================${NC}" | tee -a "$LOG_FILE"
            echo -e "${PURPLE}$message${NC}" | tee -a "$LOG_FILE"
            echo -e "${PURPLE}================================================${NC}" | tee -a "$LOG_FILE"
            ;;
    esac
    
    echo "[$timestamp] [$level] $message" >> "$LOG_FILE"
}

##############################################################################
# 显示头部信息
##############################################################################
show_header() {
    clear
    echo -e "${BLUE}"
    echo "================================================================"
    echo "                🏗️  爱通行企业级微服务架构一键部署平台"
    echo "                   AITS Ansible Automation Platform"
    echo "================================================================"
    echo -e "${NC}"
    echo "📅 部署时间: $(date '+%Y-%m-%d %H:%M:%S')"
    echo "📝 日志文件: $LOG_FILE"
    echo "🔧 配置目录: $CONFIG_DIR"
    echo ""
}

##############################################################################
# 检查环境依赖
##############################################################################
check_dependencies() {
    log "INFO" "检查系统依赖..."
    
    # 检查是否为root用户
    if [[ $EUID -eq 0 ]]; then
        log "WARN" "检测到以root用户运行，建议使用普通用户配合sudo权限"
    fi
    
    # 检查必要的工具
    local tools=("ansible" "ssh" "scp" "sshpass")
    local missing_tools=()
    
    for tool in "${tools[@]}"; do
        if ! command -v "$tool" &> /dev/null; then
            missing_tools+=("$tool")
        fi
    done
    
    # 检查配置文件
    local config_files=("$CONFIG_DIR/deployment_config.ini")
    local missing_configs=()
    
    for config in "${config_files[@]}"; do
        if [[ ! -f "$config" ]]; then
            missing_configs+=("$config")
        fi
    done
    
    if [[ ${#missing_tools[@]} -gt 0 ]]; then
        log "ERROR" "缺少必要工具: ${missing_tools[*]}"
        echo -e "${YELLOW}安装指南:${NC}"
        echo "  Ubuntu/Debian: sudo apt update && sudo apt install -y ansible sshpass"
        echo "  CentOS/RHEL:   sudo yum install -y ansible sshpass"
        exit 1
    fi
    
    if [[ ${#missing_configs[@]} -gt 0 ]]; then
        log "ERROR" "缺少配置文件: ${missing_configs[*]}"
        log "INFO" "请确保已创建统一配置文件: $CONFIG_DIR/deployment_config.ini"
        exit 1
    fi
    
    log "SUCCESS" "依赖检查通过"
}

##############################################################################
# 配置管理函数
##############################################################################
copy_configs() {
    log "INFO" "使用统一配置文件: $CONFIG_DIR/deployment_config.ini"
}

##############################################################################
# SSH免密登录配置
##############################################################################
setup_ssh_no_password() {
    log "HEADER" "第一步：SSH免密登录配置"
    
    echo -e "${YELLOW}此操作将配置所有服务器之间的SSH免密登录${NC}"
    read -p "是否继续？(y/N): " confirm
    
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        log "INFO" "用户取消SSH配置"
        return 0
    fi
    
    cd "$CLOSED_LOGIN_DIR"
    ./setup_ssh_no_password.sh
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "SSH免密登录配置完成"
    else
        log "ERROR" "SSH免密登录配置失败"
        return 1
    fi
    
    cd "$SCRIPT_DIR"
}

##############################################################################
# Ansible环境配置
##############################################################################
setup_ansible_environment() {
    log "HEADER" "第二步：Ansible环境配置"
    
    echo -e "${YELLOW}此操作将安装和配置Ansible环境${NC}"
    read -p "是否继续？(y/N): " confirm
    
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        log "INFO" "用户取消Ansible环境配置"
        return 0
    fi
    
    cd "$ANSIBLE_DIR"
    ./configure_ansible_inventory.sh
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Ansible环境配置完成"
    else
        log "ERROR" "Ansible环境配置失败"
        return 1
    fi
    
    cd "$SCRIPT_DIR"
}

##############################################################################
# Docker环境部署
##############################################################################
deploy_docker_environment() {
    log "HEADER" "第三步：Docker环境部署"
    
    echo -e "${YELLOW}此操作将在docker_servers组（仅server-194到server-197）上部署Docker环境${NC}"
    read -p "是否继续？(y/N): " confirm
    
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        log "INFO" "用户取消Docker环境部署"
        return 0
    fi
    
    cd "$DOCKER_DIR"
    
    # 执行Docker部署剧本 - 使用统一配置文件，只在docker_servers组上执行
    log "INFO" "开始执行Docker部署..."
    log "INFO" "将只在docker_servers组中的实际服务器上部署Docker，不会尝试在VIP地址上安装"
    ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" ansible_bash/install_docker_ansible.yml --limit docker_servers
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Docker环境部署完成"
    else
        log "ERROR" "Docker环境部署失败"
        return 1
    fi
    
    cd "$SCRIPT_DIR"
}

##############################################################################
# Docker Compose部署
##############################################################################
deploy_docker_compose() {
    log "HEADER" "第四步：Docker Compose部署"
    
    echo -e "${YELLOW}此操作将在compose_servers组上部署Docker Compose环境${NC}"
    read -p "是否继续？(y/N): " confirm
    
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        log "INFO" "用户取消Docker Compose部署"
        return 0
    fi
    
    cd "$COMPOSE_DIR"
    
    # 执行Compose部署剧本 - 使用统一配置文件
    log "INFO" "开始执行Docker Compose部署..."
    ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_docker_compose.yml --limit compose_servers
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Docker Compose部署完成"
    else
        log "ERROR" "Docker Compose部署失败"
        return 1
    fi
    
    cd "$SCRIPT_DIR"
}

##############################################################################
# 中间件服务部署
##############################################################################
deploy_middleware() {
    log "HEADER" "第五步：中间件服务部署"
    
    echo -e "${YELLOW}选择要部署的中间件服务:${NC}"
    echo "1. 全部中间件 (MySQL + Redis + Nacos + Nginx + Keepalived)"
    echo "2. 仅MySQL集群"
    echo "3. 仅Redis集群"
    echo "4. 仅Nacos集群"
    echo "5. 仅Nginx + Keepalived"
    echo "6. 返回上级菜单"
    
    read -p "请选择 (1-6): " choice
    
    cd "$MIDDLE_DIR"
    
    case "$choice" in
        1)
            log "INFO" "部署全部中间件服务..."
            deploy_all_middleware
            ;;
        2)
            log "INFO" "仅部署MySQL集群..."
            deploy_mysql_only
            ;;
        3)
            log "INFO" "仅部署Redis集群..."
            deploy_redis_only
            ;;
        4)
            log "INFO" "仅部署Nacos集群..."
            deploy_nacos_only
            ;;
        5)
            log "INFO" "仅部署Nginx + Keepalived..."
            deploy_nginx_only
            ;;
        6)
            return 0
            ;;
        *)
            log "ERROR" "无效选择"
            return 1
            ;;
    esac
    
    cd "$SCRIPT_DIR"
}

deploy_all_middleware() {
    log "INFO" "开始部署全部中间件服务..."
    
    # 使用统一配置文件，根据不同服务指定不同的限制条件
    local playbooks=(
        "deploy_mysql_cluster.yml|mysql_masters"
        "deploy_redis_cluster.yml|redis_cluster_servers"
        "deploy_nacos_cluster.yml|nacos_cluster_servers"
        "deploy_nginx_cluster.yml|nginx_servers"
        "deploy_keepalived.yml|keepaliev_servers_mysql,keepaliev_servers_nginx"
    )
    
    for playbook_info in "${playbooks[@]}"; do
        local playbook="${playbook_info%%|*}"
        local limit="${playbook_info#*|}"
        
        log "INFO" "执行剧本: $playbook (限制在: $limit)"
        ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" "$playbook" --limit "$limit"
        
        if [[ $? -ne 0 ]]; then
            log "ERROR" "剧本执行失败: $playbook"
            return 1
        fi
    done
    
    log "SUCCESS" "全部中间件服务部署完成"
}

deploy_mysql_only() {
    ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_mysql_cluster.yml --limit mysql_masters
}

deploy_redis_only() {
    ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_redis_cluster.yml --limit redis_cluster_servers
}

# 检查MySQL安装状态和连接
check_mysql_status() {
    log "INFO" "检查MySQL安装状态..."
    
    # 获取MySQL连接信息
    local mysql_host=${mysql_vip:-10.110.60.198}
    local mysql_port=${mysql_port:-3306}
    local mysql_user="root"
    local mysql_pass=${mysql_root_pass:-Root@Mysql2025}
    
    # 检查MySQL容器是否运行
    log "INFO" "检查MySQL容器状态..."
    local mysql_container_running=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker ps | grep mysql" | grep -c "Up")
    
    if [[ $mysql_container_running -eq 0 ]]; then
        log "ERROR" "MySQL容器未运行，请先部署MySQL集群"
        return 1
    fi
    
    # 测试MySQL连接
    log "INFO" "测试MySQL连接..."
    local test_result=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker exec mysql mysql -h $mysql_host -P $mysql_port -u $mysql_user -p'$mysql_pass' -e 'SELECT 1' 2>/dev/null")
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "无法连接到MySQL服务器，请检查MySQL部署状态"
        return 1
    fi
    
    log "SUCCESS" "MySQL安装状态检查通过"
    return 0
}

# 检查并创建Nacos数据库
check_and_create_nacos_db() {
    log "INFO" "检查并创建Nacos数据库..."
    
    # 获取MySQL连接信息
    local mysql_host=${mysql_vip:-10.110.60.198}
    local mysql_port=${mysql_port:-3306}
    local mysql_user="root"
    local mysql_pass=${mysql_root_pass:-Root@Mysql2025}
    local nacos_db="nacos_config"
    local nacos_user=${nacos_user:-nacos}
    local nacos_pass=${nacos_pass:-nacos}
    
    # 检查nacos数据库是否存在
    log "INFO" "检查nacos_config数据库是否存在..."
    local db_exists=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker exec mysql mysql -h $mysql_host -P $mysql_port -u $mysql_user -p'$mysql_pass' -e 'SHOW DATABASES LIKE \"$nacos_db\"' 2>/dev/null | grep -c \"$nacos_db\"")
    
    if [[ $db_exists -eq 0 ]]; then
        log "INFO" "nacos_config数据库不存在，正在创建..."
        
        # 创建nacos数据库
        local create_db_result=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker exec mysql mysql -h $mysql_host -P $mysql_port -u $mysql_user -p'$mysql_pass' -e 'CREATE DATABASE IF NOT EXISTS $nacos_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci' 2>/dev/null")
        
        if [[ $? -ne 0 ]]; then
            log "ERROR" "创建nacos_config数据库失败"
            return 1
        fi
        
        # 创建nacos用户并授权
        log "INFO" "创建nacos用户并授权..."
        local create_user_result=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker exec mysql mysql -h $mysql_host -P $mysql_port -u $mysql_user -p'$mysql_pass' -e 'CREATE USER IF NOT EXISTS \"$nacos_user\"@\"%\" IDENTIFIED BY \"$nacos_pass\"; GRANT ALL PRIVILEGES ON $nacos_db.* TO \"$nacos_user\"@\"%\"; FLUSH PRIVILEGES' 2>/dev/null")
        
        if [[ $? -ne 0 ]]; then
            log "ERROR" "创建nacos用户并授权失败"
            return 1
        fi
        
        log "SUCCESS" "nacos_config数据库和用户创建成功"
    else
        log "INFO" "nacos_config数据库已存在"
    fi
    
    log "SUCCESS" "Nacos数据库检查与创建完成"
    return 0
}

# 将SQL文件发送到MySQL容器并执行导入
execute_nacos_sql() {
    log "INFO" "将Nacos SQL文件发送到MySQL容器并执行导入..."
    
    # 获取MySQL连接信息
    local mysql_host=${mysql_vip:-10.110.60.198}
    local mysql_port=${mysql_port:-3306}
    local mysql_user="root"
    local mysql_pass=${mysql_root_pass:-Root@Mysql2025}
    local nacos_db="nacos_config"
    
    # SQL文件路径
    local sql_file_path="$MIDDLE_DIR/middle_nacos_sql/mysql-schema.sql"
    local temp_remote_path="/tmp/mysql-schema.sql"
    
    # 检查SQL文件是否存在
    if [[ ! -f "$sql_file_path" ]]; then
        log "ERROR" "Nacos SQL文件不存在: $sql_file_path"
        return 1
    fi
    
    log "INFO" "SQL文件存在，开始复制到MySQL主机..."
    
    # 将SQL文件复制到MySQL主机
    local copy_result=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m copy -a "src=$sql_file_path dest=$temp_remote_path")
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "将SQL文件复制到MySQL主机失败"
        return 1
    fi
    
    log "INFO" "SQL文件已复制到MySQL主机，正在导入到数据库..."
    
    # 执行SQL导入
    local import_result=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "cat $temp_remote_path | docker exec -i mysql mysql -h $mysql_host -P $mysql_port -u $mysql_user -p'$mysql_pass' $nacos_db 2>/dev/null")
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "SQL文件导入失败"
        return 1
    fi
    
    # 清理临时文件
    log "INFO" "清理临时文件..."
    ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "rm -f $temp_remote_path" 2>/dev/null || true
    
    log "SUCCESS" "Nacos SQL文件导入成功"
    return 0
}

deploy_nacos_only() {
    log "HEADER" "仅部署Nacos集群"
    
    # 按照顺序执行所有必要的步骤
    # 1. 检查MySQL安装状态
    check_mysql_status || {
        log "ERROR" "MySQL状态检查失败，Nacos部署中止"
        return 1
    }
    
    # 2. 检查并创建Nacos数据库
    check_and_create_nacos_db || {
        log "ERROR" "Nacos数据库检查与创建失败，Nacos部署中止"
        return 1
    }
    
    # 3. 执行Nacos SQL导入
    execute_nacos_sql || {
        log "ERROR" "Nacos SQL导入失败，Nacos部署中止"
        return 1
    }
    
    # 4. 执行Nacos部署playbook
    log "INFO" "开始执行Nacos部署..."
    ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_nacos_cluster.yml --limit nacos_cluster_servers
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Nacos集群部署完成"
        return 0
    else
        log "ERROR" "Nacos集群部署失败"
        return 1
    fi
}

deploy_nginx_only() {
    ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_nginx_cluster.yml --limit nginx_servers
    ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_keepalived.yml --limit keepaliev_servers_nginx,keepaliev_servers_mysql
}

##############################################################################
# 应用服务部署
##############################################################################
deploy_applications() {
    log "HEADER" "第六步：应用服务部署"
    
    echo -e "${YELLOW}此操作将在install_app_servers组上部署所有应用微服务${NC}"
    read -p "是否继续？(y/N): " confirm
    
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        log "INFO" "用户取消应用服务部署"
        return 0
    fi
    
    cd "$APPS_DIR"
    
    # 执行应用部署剧本 - 使用统一的配置文件
    log "INFO" "开始执行应用服务部署..."
    local apps_config_file="$CONFIG_DIR/deployment_config.ini"
    
    if [[ ! -f "$apps_config_file" ]]; then
        log "ERROR" "应用服务器配置文件不存在: $apps_config_file"
        cd "$SCRIPT_DIR"
        return 1
    fi
    
    log "INFO" "使用配置文件: $apps_config_file"
    ansible-playbook -i "$apps_config_file" site.yml --limit install_app_servers
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "应用服务部署完成"
    else
        log "ERROR" "应用服务部署失败"
        return 1
    fi
    
    cd "$SCRIPT_DIR"
}

##############################################################################
# 完整部署流程
##############################################################################
full_deployment() {
    log "HEADER" "完整部署流程"
    
    echo -e "${RED}⚠️  这将执行完整的部署流程，包括所有组件${NC}"
    echo "部署流程:"
    echo "1. SSH免密登录配置"
    echo "2. Ansible环境配置" 
    echo "3. Docker环境部署"
    echo "4. Docker Compose部署"
    echo "5. 中间件服务部署 (MySQL + Redis + Nacos + Nginx + Keepalived)"
    echo "6. 应用服务部署"
    echo ""
    
    read -p "确认执行完整部署？(输入 'Y/y' 确认): " confirm
    
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        log "INFO" "用户取消完整部署"
        return 0
    fi
    
    # 执行各个步骤
    setup_ssh_no_password || return 1
    setup_ansible_environment || return 1
    deploy_docker_environment || return 1
    deploy_docker_compose || return 1
    deploy_all_middleware || return 1
    deploy_applications || return 1
    
    log "SUCCESS" "🎉 完整部署流程执行完毕！"
    
    # 显示部署总结
    show_deployment_summary
}

##############################################################################
# 检查部署状态
##############################################################################
check_deployment_status() {
    log "HEADER" "检查部署状态"
    
    echo -e "${YELLOW}此操作将检查各部署组件的运行状态${NC}"
    read -p "是否继续？(y/N): " confirm
    
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        log "INFO" "用户取消部署状态检查"
        return 0
    fi
    
    local all_components_ok=true
    
    log "INFO" "开始检查各组件状态..."
    
    # 检查MySQL状态
    log "INFO" "检查MySQL集群状态..."
    if ! check_mysql_status; then
        log "ERROR" "MySQL集群状态检查失败"
        all_components_ok=false
    else
        log "SUCCESS" "MySQL集群状态正常"
    fi
    
    # 检查Docker状态（所有Docker服务器）
    log "INFO" "检查Docker服务状态..."
    local docker_check=$(ansible "docker_servers" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker info > /dev/null 2>&1; echo $?" 2>/dev/null)
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Docker服务状态正常"
    else
        log "ERROR" "Docker服务状态检查失败"
        all_components_ok=false
    fi
    
    # 检查Nacos集群状态
    log "INFO" "检查Nacos集群状态..."
    local nacos_check=$(ansible "nacos_cluster_servers" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker ps | grep nacos-server" 2>/dev/null)
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Nacos集群容器运行状态正常"
    else
        log "ERROR" "Nacos集群容器状态检查失败"
        all_components_ok=false
    fi
    
    # 检查Redis集群状态
    log "INFO" "检查Redis集群状态..."
    local redis_check=$(ansible "redis_cluster_servers" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker ps | grep redis" 2>/dev/null)
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Redis集群容器运行状态正常"
    else
        log "ERROR" "Redis集群容器状态检查失败"
        all_components_ok=false
    fi
    
    # 检查应用服务状态
    log "INFO" "检查应用服务状态..."
    local apps_check=$(ansible "install_app_servers" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker ps | grep aits-" 2>/dev/null)
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "应用服务容器运行状态正常"
    else
        log "WARN" "应用服务容器可能未部署或运行异常"
        # 应用服务检查失败不影响整体状态，仅显示警告
    fi
    
    # 显示检查总结
    if $all_components_ok; then
        log "SUCCESS" "🎉 所有关键组件状态检查通过！"
    else
        log "WARN" "⚠️  部分组件状态检查失败，请查看详细日志进行排查"
        return 1
    fi
    
    return 0
}

##############################################################################
# 部署总结显示
##############################################################################
show_deployment_summary() {
    log "HEADER" "部署总结"
    echo -e "${GREEN}✅ 部署完成时间: $(date '+%Y-%m-%d %H:%M:%S')${NC}"
    echo -e "${BLUE}📝 详细日志请查看: $LOG_FILE${NC}"
    echo -e "${YELLOW}⚠️  请检查各组件运行状态后再进行生产使用${NC}"
}

##############################################################################
# 环境仅部署
##############################################################################
environment_only() {
    log "HEADER" "仅部署环境组件"
    
    setup_ssh_no_password || return 1
    setup_ansible_environment || return 1
    deploy_docker_environment || return 1
    deploy_docker_compose || return 1
    
    log "SUCCESS" "✅ 环境组件部署完成"
}

##############################################################################
# Nacos配置导入
##############################################################################
import_nacos_config() {
    log "HEADER" "Nacos配置导入"
    
    echo -e "${YELLOW}此操作将配置文件复制到Nacos主机并在那里执行导入操作${NC}"
    read -p "是否继续？(y/N): " confirm
    
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        log "INFO" "用户取消Nacos配置导入"
        return 0
    fi
    
    # 本地导入配置目录
    local local_import_dir="$MIDDLE_DIR/import_config"
    
    # 检查本地import_nacos.sh脚本是否存在
    if [[ ! -f "$local_import_dir/import_nacos.sh" ]]; then
        log "ERROR" "Nacos配置导入脚本不存在: $local_import_dir/import_nacos.sh"
        return 1
    fi
    
    # 配置目录名称 - 必须与import_nacos.sh中期望的目录名一致
    local config_dir_name="middle_nacos_conf"
    
    # 检查本地nacos.cfg配置文件是否存在
    if [[ ! -f "$local_import_dir/nacos.cfg" ]]; then
        log "WARN" "nacos.cfg配置文件不存在，将创建默认配置文件"
        
        # 创建默认配置文件
        cat > "$local_import_dir/nacos.cfg" << EOF
# Nacos服务器配置
NACOS_USER=nacos
NACOS_PASSWORD=nacos
NACOS_PORT=8848
NACOS_NAMESPACE=

# 配置文件目录
CONFIG_DIR=./middle_nacos_conf
EOF
        
        log "INFO" "已创建默认配置文件，请根据实际情况修改 $local_import_dir/nacos.cfg"
        log "INFO" "请确保配置目录 $local_import_dir/$config_dir_name 存在并包含要导入的配置文件"
        
        # 创建默认配置目录
        mkdir -p "$local_import_dir/$config_dir_name"
    else
        # 如果配置文件已存在，确保其中的CONFIG_DIR配置正确
        # 先备份原配置文件
        cp "$local_import_dir/nacos.cfg" "$local_import_dir/nacos.cfg.bak"
        
        # 更新CONFIG_DIR配置为正确的值
        sed -i "s|CONFIG_DIR=.*|CONFIG_DIR=./middle_nacos_conf|g" "$local_import_dir/nacos.cfg"
        
        log "INFO" "已更新nacos.cfg中的配置目录路径为 middle_nacos_conf"
        log "INFO" "原始配置已备份到 $local_import_dir/nacos.cfg.bak"
        
        read -p "是否继续导入？(y/N): " continue_import
        if [[ ! "$continue_import" =~ ^[Yy]$ ]]; then
            log "INFO" "用户取消Nacos配置导入"
            return 0
        fi
    fi
    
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
    
    # 配置目录名称 - 必须与import_nacos.sh中期望的目录名一致
    local config_dir_name="middle_nacos_conf"
    
    # 先检查配置目录是否存在，如果不存在则创建空目录
    if [[ ! -d "$local_import_dir/$config_dir_name" ]]; then
        log "WARN" "配置目录 $local_import_dir/$config_dir_name 不存在，将创建空目录"
        mkdir -p "$local_import_dir/$config_dir_name"
        log "INFO" "请将您的Nacos配置文件(yaml格式)放置在以下位置: $local_import_dir/$config_dir_name/"
        log "INFO" "配置文件应该遵循以下命名规则: [服务名].yaml 或 [服务名]-test.yaml"
    else
        # 检查目录中是否有yaml文件
        if [[ -z "$(ls -A "$local_import_dir/$config_dir_name"/*.yaml 2>/dev/null)" ]]; then
            log "WARN" "配置目录 $local_import_dir/$config_dir_name 存在但为空"
            log "INFO" "请将您的Nacos配置文件(yaml格式)放置在以下位置: $local_import_dir/$config_dir_name/"
            log "INFO" "配置文件应该遵循以下命名规则: [服务名].yaml 或 [服务名]-test.yaml"
            
            # 添加交互式确认
            read -p "目录中没有找到配置文件，是否继续执行导入操作? (y/N): " confirm
            if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
                log "INFO" "用户取消导入操作"
                return 0
            fi
        else
            log "INFO" "已找到配置文件，将开始导入操作"
            
            # 显示找到的配置文件列表
            log "INFO" "找到的配置文件列表:"
            ls -la "$local_import_dir/$config_dir_name"/*.yaml | awk '{print "  " $NF}'
        fi
    fi
    
    # 复制配置目录到远程Nacos主机
    log "INFO" "正在复制配置目录 $local_import_dir/$config_dir_name 到远程主机 $nacos_server 的 $remote_dir/$config_dir_name"
    
    # 先检查本地配置目录中的文件
    local file_count=$(ls -1 "$local_import_dir/$config_dir_name"/*.yaml "$local_import_dir/$config_dir_name"/*.yml 2>/dev/null | wc -l)
    log "INFO" "本地配置目录中找到 $file_count 个配置文件"
    
    # 添加详细输出模式的ansible复制命令
    ansible "$nacos_server" -i "$CONFIG_DIR/deployment_config.ini" -m copy -a "src=$local_import_dir/$config_dir_name dest=$remote_dir/"
    
    if [[ $? -ne 0 ]]; then
        log "ERROR" "复制配置目录失败，请检查源路径和目标主机连接"
        # 尝试逐个文件复制作为备选方案
        log "INFO" "尝试逐个文件复制..."
        local failed_copy=false
        # 使用数组来处理可能不存在的文件，避免语法错误
        local config_files_array=()
        for ext in yaml yml; do
            for file in "$local_import_dir/$config_dir_name"/*.$ext; do
                if [[ -f "$file" ]]; then
                    config_files_array+=("$file")
                fi
            done
        done
        
        # 遍历找到的配置文件
        for config_file in "${config_files_array[@]}"; do
            if [[ -f "$config_file" ]]; then
                local filename=$(basename "$config_file")
                log "INFO" "复制文件: $filename"
                ansible "$nacos_server" -i "$CONFIG_DIR/deployment_config.ini" -m copy -a "src=$config_file dest=$remote_dir/$config_dir_name/$filename"
                if [[ $? -ne 0 ]]; then
                    log "ERROR" "复制文件 $filename 失败"
                    failed_copy=true
                else
                    log "INFO" "复制文件 $filename 成功"
                fi
            fi
        done
        
        if [[ "$failed_copy" == true ]]; then
            log "ERROR" "部分或全部配置文件复制失败"
        else
            log "INFO" "配置文件复制成功（逐个文件模式）"
        fi
    else
        log "INFO" "配置目录复制成功"
        
        # 验证远程主机上的文件是否存在
        log "INFO" "验证远程主机上的配置文件..."
        ansible "$nacos_server" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "ls -la $remote_dir/$config_dir_name/" -vvv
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
}


##############################################################################
# 主菜单
##############################################################################
show_main_menu() {
    while true; do
        show_header
        echo -e "${CYAN}请选择部署模式:${NC}"
        echo "1. 完整部署 (所有组件: 环境 + 中间件 + 应用)"
        echo "2. 仅部署环境组件 (SSH + Ansible + Docker + Compose)"
        echo "3. 部署中间件服务 (单独部署各类中间件)"
        echo "4. 部署应用服务 (需先完成环境和中间件部署)"
        echo "5. 导入Nacos配置文件"
        echo "6. 检查系统依赖"
        echo "7. 退出部署工具"
        echo ""
        read -p "请输入选项 (1-7): " choice
        
        case "$choice" in
            1)
                full_deployment
                read -p "按回车键返回主菜单..."
                ;;
            2)
                environment_only
                read -p "按回车键返回主菜单..."
                ;;
            3)
                deploy_middleware
                read -p "按回车键返回主菜单..."
                ;;
            4)
                deploy_applications
                read -p "按回车键返回主菜单..."
                ;;
            5)
                import_nacos_config
                read -p "按回车键返回主菜单..."
                ;;
            6)
                check_dependencies
                read -p "按回车键返回主菜单..."
                ;;
            7)
                log "INFO" "用户退出部署工具"
                echo -e "${GREEN}感谢使用爱通行部署平台，再见！${NC}"
                exit 0
                ;;
            *)
                log "ERROR" "无效选项，请输入1-7之间的数字"
                read -p "按回车键返回主菜单..."
                ;;
        esac
    done
}

##############################################################################
# 脚本入口
##############################################################################
check_dependencies
show_main_menu