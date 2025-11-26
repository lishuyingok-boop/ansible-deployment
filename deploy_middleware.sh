#!/bin/bash

##############################################################################
# 爱通行企业级微服务架构 - 中间件部署脚本
# 部署内容：MySQL + Redis + Nacos + Nginx + Keepalived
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
MIDDLE_DIR="$SCRIPT_DIR/integration_deployment/middle_install"
CONFIG_DIR="$SCRIPT_DIR/config"

# 日志文件
LOG_DIR="$SCRIPT_DIR/logs"
LOG_FILE="$LOG_DIR/deployment_middleware_$(date +%Y%m%d_%H%M%S).log"

# 创建日志目录
mkdir -p "$LOG_DIR"

##############################################################################
# 从配置文件加载变量
##############################################################################
load_config() {
    local config_file="$CONFIG_DIR/deployment_config.ini"
    
    log "INFO" "从配置文件加载变量: $config_file"
    
    if [[ -f "$config_file" ]]; then
        # 读取配置文件中的变量
        while IFS= read -r line || [[ -n "$line" ]]; do
            # 跳过注释和空行
            line=$(echo "$line" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')
            [[ -z "$line" || "$line" == \#* ]] && continue
            
            # 检查是否包含等号
            if [[ "$line" == *"="* ]]; then
                # 提取key和value（只分割第一个等号）
                key="${line%%=*}"
                value="${line#*=}"
                
                # 清理key和value
                key=$(echo "$key" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')
                value=$(echo "$value" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')
                
                # 检查key是否有效（只包含字母、数字、下划线）
                if [[ "$key" =~ ^[a-zA-Z_][a-zA-Z0-9_]*$ ]]; then
                    # 移除value可能的引号
                    if [[ "$value" == \"*\" ]] || [[ "$value" == \'*\' ]] || [[ "$value" == \`*\` ]]; then
                        value="${value:1:-1}"
                    fi
                    # 设置环境变量
                    export "$key=$value"
                    log "DEBUG" "加载变量: $key=$value"
                else
                    log "WARN" "跳过无效的键名: $key"
                fi
            else
                log "WARN" "跳过无效的配置行: $line"
            fi
        done < "$config_file"
        
        return 0
    else
        log "ERROR" "配置文件不存在: $config_file"
        return 1
    fi
}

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
    echo "                🏗️  爱通行中间件部署脚本"
    echo "             Middleware: MySQL + Redis + Nacos + Nginx + Keepalived"
    echo "================================================================"
    echo -e "${NC}"
    echo "📅 部署时间: $(date '+%Y-%m-%d %H:%M:%S')"
    echo "📝 日志文件: $LOG_FILE"
    echo "🔧 配置目录: $CONFIG_DIR"
    echo ""
}

##############################################################################
# 检查环境依赖（基础工具 + 已部署的环境）
##############################################################################
check_dependencies() {
    log "INFO" "开始中间件依赖检查..."
    
    # 检查必要工具
    local tools=("ansible" "ssh" "docker" "docker-compose")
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
    
    # 检查Docker是否运行
    if ! systemctl is-active --quiet docker; then
        log "ERROR" "Docker服务未运行，请先启动Docker"
        exit 1
    fi
    
    # 输出错误并退出
    if [[ ${#missing_tools[@]} -gt 0 ]]; then
        log "ERROR" "缺少必要工具: ${missing_tools[*]}"
        exit 1
    fi
    
    if [[ ${#missing_configs[@]} -gt 0 ]]; then
        log "ERROR" "缺少配置文件: ${missing_configs[*]}"
        exit 1
    fi
    
    log "SUCCESS" "中间件依赖检查通过"
}

##############################################################################
# 部署全部中间件
##############################################################################
deploy_all_middleware() {
    log "HEADER" "开始部署全部中间件"
    
    cd "$MIDDLE_DIR"
    
    # 按顺序部署中间件（依赖顺序：MySQL → Redis → Nacos → Nginx → Keepalived）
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
        
        log "INFO" "执行剧本: $playbook（部署到: $limit）"
        ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" "$playbook" --limit "$limit"
        
        if [[ $? -ne 0 ]]; then
            log "ERROR" "剧本执行失败: $playbook"
            exit 1
        fi
    done
    
    log "SUCCESS" "全部中间件部署完成"
    cd "$SCRIPT_DIR"
}

##############################################################################
# 检查MySQL安装状态和连接
##############################################################################
check_mysql_status() {
    log "INFO" "检查MySQL安装状态..."
    
    # 加载配置文件
    load_config
    if [[ $? -ne 0 ]]; then
        log "ERROR" "无法加载配置文件，无法获取MySQL连接信息"
        exit 1
    fi
    
    # 直接使用localhost作为MySQL主机，因为命令通过ansible在MySQL主机上执行docker命令
    local mysql_host="localhost"
    local mysql_port=${mysql_port:-3306}
    local mysql_user="root"
    local mysql_pass=${mysql_root_pass}
    
    # 检查MySQL容器是否运行
    local mysql_container_running=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker ps | grep mysql" | grep -c "Up")
    if [[ $mysql_container_running -eq 0 ]]; then
        log "ERROR" "MySQL容器未运行"
        exit 1
    fi
    
    # 测试MySQL连接
    local test_result=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker exec mysql mysql -h $mysql_host -P $mysql_port -u $mysql_user -p'$mysql_pass' -e 'SELECT 1' 2>/dev/null")
    if [[ $? -ne 0 ]]; then
        log "ERROR" "无法连接到MySQL服务器"
        exit 1
    fi
    
    log "SUCCESS" "MySQL状态检查通过"
}

##############################################################################
# 检查并创建Nacos数据库
##############################################################################
check_and_create_nacos_db() {
    log "INFO" "检查并创建Nacos数据库..."
    
    # 加载配置文件
    load_config
    if [[ $? -ne 0 ]]; then
        return 1
    fi
    
    # 检查必要的环境变量是否设置
    if [[ -z "$mysql_root_pass" ]]; then
        log "ERROR" "mysql_root_pass变量未设置，请检查配置"
        return 1
    fi
    
    # 直接使用localhost作为MySQL主机，因为命令通过ansible在MySQL主机上执行docker命令
    local mysql_host="localhost"
    local mysql_port=${mysql_port:-3306}
    local mysql_user="root"
    local mysql_pass=${mysql_root_pass}
    local nacos_db="nacos_config"
    local nacos_user=${nacos_user:-nacos}
    local nacos_pass=${nacos_pass:-nacos}
    
    # 检查nacos数据库是否存在
    # 使用更健壮的方式获取数据库存在状态，确保只返回数字
    local db_exists=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker exec mysql mysql -h $mysql_host -P $mysql_port -u $mysql_user -p'$mysql_pass' -e 'SHOW DATABASES LIKE \"$nacos_db\"' 2>/dev/null | grep -c \"$nacos_db\"" | grep -o '[0-9]' || echo "0")
    
    # 确保db_exists是数字，如果不是则默认为0
    if ! [[ $db_exists =~ ^[0-9]+$ ]]; then
        db_exists=0
    fi
    
    if [[ $db_exists -eq 0 ]]; then
        log "INFO" "创建nacos_config数据库和用户..."
        log "INFO" "使用参数: mysql_host=$mysql_host, mysql_port=$mysql_port, mysql_user=$mysql_user"
        
        # 创建数据库，不重定向错误输出以便查看详细错误信息
        log "INFO" "执行创建数据库命令..."
        local create_db_result=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker exec mysql mysql -h $mysql_host -P $mysql_port -u $mysql_user -p'$mysql_pass' -e 'CREATE DATABASE IF NOT EXISTS $nacos_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci'")
        local create_db_rc=$?
        
        if [[ $create_db_rc -ne 0 ]]; then
            log "ERROR" "创建数据库失败: $create_db_result"
            return 1
        fi
        
        # 创建用户并授权
        log "INFO" "执行创建用户和授权命令..."
        local create_user_result=$(ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "docker exec mysql mysql -h $mysql_host -P $mysql_port -u $mysql_user -p'$mysql_pass' -e 'CREATE USER IF NOT EXISTS \"$nacos_user\"@\"%\" IDENTIFIED BY \"$nacos_pass\"; GRANT ALL PRIVILEGES ON $nacos_db.* TO \"$nacos_user\"@\"%\"; FLUSH PRIVILEGES'")
        local create_user_rc=$?
        
        if [[ $create_user_rc -ne 0 ]]; then
            log "ERROR" "创建用户并授权失败: $create_user_result"
            return 1
        fi
        
        log "SUCCESS" "nacos_config数据库和用户创建成功"
    else
        log "INFO" "nacos_config数据库已存在"
    fi
}

##############################################################################
# 执行Nacos SQL导入
##############################################################################
execute_nacos_sql() {
    log "INFO" "导入Nacos初始化SQL..."
    
    # 加载配置文件
    load_config
    if [[ $? -ne 0 ]]; then
        log "ERROR" "无法加载配置文件，无法获取MySQL连接信息"
        exit 1
    fi
    
    # 直接使用localhost作为MySQL主机，因为命令通过ansible在MySQL主机上执行docker命令
    local mysql_host="localhost"
    local mysql_port=${mysql_port:-3306}
    local mysql_user="root"
    local mysql_pass=${mysql_root_pass}
    local nacos_db="nacos_config"
    local sql_file_path="$MIDDLE_DIR/import_config/middle_nacos_sql/mysql-schema.sql"
    local temp_remote_path="/tmp/mysql-schema.sql"
    
    # 检查SQL文件是否存在
    if [[ ! -f "$sql_file_path" ]]; then
        log "ERROR" "Nacos SQL文件不存在: $sql_file_path"
        exit 1
    fi
    
    # 复制SQL文件到MySQL主机
    ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m copy -a "src=$sql_file_path dest=$temp_remote_path"
    # 执行SQL导入
    ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "cat $temp_remote_path | docker exec -i mysql mysql -h $mysql_host -P $mysql_port -u $mysql_user -p'$mysql_pass' $nacos_db 2>/dev/null"
    # 清理临时文件
    ansible "mysql_masters[0]" -i "$CONFIG_DIR/deployment_config.ini" -m shell -a "rm -f $temp_remote_path" 2>/dev/null || true
    
    log "SUCCESS" "Nacos SQL导入成功"
}

##############################################################################
# Nacos部署（依赖MySQL）
##############################################################################
deploy_nacos_only() {
    log "HEADER" "部署Nacos集群（依赖MySQL）"
    check_mysql_status
    check_and_create_nacos_db
    execute_nacos_sql
    
    cd "$MIDDLE_DIR"
    ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_nacos_cluster.yml --limit nacos_cluster_servers
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Nacos集群部署完成"
    else
        log "ERROR" "Nacos集群部署失败"
        exit 1
    fi
    cd "$SCRIPT_DIR"
}

##############################################################################
# 部署总结
##############################################################################
show_deployment_summary() {
    log "HEADER" "中间件部署总结"
    echo -e "${GREEN}✅ 中间件部署完成时间: $(date '+%Y-%m-%d %H:%M:%S')${NC}"
    echo -e "${BLUE}📝 详细日志请查看: $LOG_FILE${NC}"
    echo -e "${YELLOW}⚠️  中间件部署完成，可继续部署应用服务${NC}"
}

##############################################################################
# 脚本入口
##############################################################################
show_header
check_dependencies
# 先部署Keepalived
log "HEADER" "第一步：部署Keepalived"
cd "$MIDDLE_DIR"
ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_keepalived.yml --limit keepaliev_servers_mysql,keepaliev_servers_nginx
log "SUCCESS" "Keepalived部署完成"
cd "$SCRIPT_DIR"

# 部署MySQL（Nacos依赖）
log "HEADER" "第二步：部署MySQL集群"
cd "$MIDDLE_DIR"
ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_mysql_cluster.yml --limit mysql_masters
log "SUCCESS" "MySQL集群部署完成"
cd "$SCRIPT_DIR"

# 部署Nacos（依赖MySQL初始化）
deploy_nacos_only

# 部署Redis
log "HEADER" "第三步：部署Redis集群"
cd "$MIDDLE_DIR"
ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_redis_cluster.yml --limit redis_cluster_servers
log "SUCCESS" "Redis集群部署完成"
cd "$SCRIPT_DIR"

# 部署Nginx
log "HEADER" "第四步：部署Nginx集群"
cd "$MIDDLE_DIR"
ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_nginx_cluster.yml --limit nginx_servers
log "SUCCESS" "Nginx集群部署完成"
cd "$SCRIPT_DIR"

show_deployment_summary
echo -e "${GREEN}🎉 中间件部署全部完成！${NC}"