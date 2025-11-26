#!/bin/bash

##############################################################################
# 爱通行企业级微服务架构 - 环境部署脚本
# 部署内容：SSH免密登录 + Ansible环境 + Docker + Docker Compose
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
CONFIG_DIR="$SCRIPT_DIR/config"

# 日志文件
LOG_DIR="$SCRIPT_DIR/logs"
LOG_FILE="$LOG_DIR/deployment_environment_$(date +%Y%m%d_%H%M%S).log"

# 创建日志目录
mkdir -p "$LOG_DIR"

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
    echo "                🏗️  爱通行环境部署脚本"
    echo "             Environment: SSH + Ansible + Docker + Compose"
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
    log "INFO" "开始环境基础检查..."
    
    # 检查是否为root用户
    if [[ $EUID -eq 0 ]]; then
        log "WARN" "检测到以root用户运行，建议使用普通用户配合sudo权限"
    fi
    
    # 只检查最基本的SSH工具
    if ! command -v ssh &> /dev/null; then
        log "ERROR" "缺少基本工具: ssh"
        echo -e "${YELLOW}请先安装SSH客户端${NC}"
        exit 1
    fi
    
    # 检查配置文件
    if [[ ! -f "$CONFIG_DIR/deployment_config.ini" ]]; then
        log "ERROR" "缺少配置文件: $CONFIG_DIR/deployment_config.ini"
        log "INFO" "请确保已创建统一配置文件"
        exit 1
    fi
    
    log "INFO" "基础环境检查完成，将在部署过程中安装所需工具"
}

##############################################################################
# 配置文件复制
##############################################################################
copy_configs() {
    log "INFO" "使用统一配置文件: $CONFIG_DIR/deployment_config.ini"
}

##############################################################################
# SSH免密登录配置
##############################################################################
setup_ssh_no_password() {
    log "HEADER" "第一步：SSH免密登录配置"
    
    cd "$CLOSED_LOGIN_DIR"
    ./setup_ssh_no_password.sh
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "SSH免密登录配置完成"
    else
        log "ERROR" "SSH免密登录配置失败"
        exit 1
    fi
    
    cd "$SCRIPT_DIR"
}

##############################################################################
# Ansible环境安装与配置
##############################################################################
setup_ansible_environment() {
    log "HEADER" "第二步：Ansible环境安装与配置"
    
    cd "$ANSIBLE_DIR"
    # 安装Ansible包
    log "INFO" "开始安装Ansible包"
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Ansible安装完成"
        # 配置Ansible清单
        log "INFO" "开始配置Ansible清单"
        ./configure_ansible_inventory.sh
        
        if [[ $? -eq 0 ]]; then
            log "SUCCESS" "Ansible环境配置完成"
        else
            log "ERROR" "Ansible环境配置失败"
            exit 1
        fi
    else
        log "ERROR" "Ansible安装失败"
        exit 1
    fi
    
    cd "$SCRIPT_DIR"
}

##############################################################################
# Docker环境部署
##############################################################################
deploy_docker_environment() {
    log "HEADER" "第三步：Docker环境部署"
    
    cd "$DOCKER_DIR"
    log "INFO" "开始执行Docker部署（仅部署到docker_servers组）"
    ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" ansible_bash/install_docker_ansible.yml --limit docker_servers
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Docker环境部署完成"
    else
        log "ERROR" "Docker环境部署失败"
        exit 1
    fi
    
    cd "$SCRIPT_DIR"
}

##############################################################################
# Docker Compose部署
##############################################################################
deploy_docker_compose() {
    log "HEADER" "第四步：Docker Compose部署"
    
    cd "$COMPOSE_DIR"
    log "INFO" "开始执行Docker Compose部署（仅部署到compose_servers组）"
    ansible-playbook -i "$CONFIG_DIR/deployment_config.ini" deploy_docker_compose.yml --limit compose_servers
    
    if [[ $? -eq 0 ]]; then
        log "SUCCESS" "Docker Compose部署完成"
    else
        log "ERROR" "Docker Compose部署失败"
        exit 1
    fi
    
    cd "$SCRIPT_DIR"
}

##############################################################################
# 部署总结
##############################################################################
show_deployment_summary() {
    log "HEADER" "环境部署总结"
    echo -e "${GREEN}✅ 环境部署完成时间: $(date '+%Y-%m-%d %H:%M:%S')${NC}"
    echo -e "${BLUE}📝 详细日志请查看: $LOG_FILE${NC}"
    echo -e "${YELLOW}⚠️  环境部署完成，可继续部署中间件${NC}"
}

##############################################################################
# 脚本入口
##############################################################################
show_header
check_dependencies
copy_configs

# 按照要求的顺序执行部署步骤
log "INFO" "开始执行部署步骤..."

# 第一步：执行closed_login的sh脚本
setup_ssh_no_password

# 第二步：执行安装ansible的脚本并配置
setup_ansible_environment

# 第三步：安装docker
deploy_docker_environment

# 第四步：安装compose
deploy_docker_compose

show_deployment_summary

echo -e "${GREEN}🎉 环境部署全部完成！${NC}"