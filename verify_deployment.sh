#!/bin/bash

##############################################################################
# 部署脚本验证工具
# 验证一键部署脚本的功能和配置
##############################################################################

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 脚本目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEPLOY_SCRIPT="$SCRIPT_DIR/deploy_all.sh"
CONFIG_FILE="$SCRIPT_DIR/config/deployment_config.ini"

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  一键部署脚本验证工具${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# 检查主脚本文件
echo -e "${YELLOW}检查主脚本文件...${NC}"
if [[ -f "$DEPLOY_SCRIPT" ]]; then
    echo -e "${GREEN}✅ 主脚本文件存在: $DEPLOY_SCRIPT${NC}"
else
    echo -e "${RED}❌ 主脚本文件不存在${NC}"
    exit 1
fi

# 检查脚本权限
if [[ -x "$DEPLOY_SCRIPT" ]]; then
    echo -e "${GREEN}✅ 脚本具有执行权限${NC}"
else
    echo -e "${RED}❌ 脚本无执行权限${NC}"
    exit 1
fi

# 检查配置目录和文件
echo -e "\n${YELLOW}检查配置文件...${NC}"
if [[ -d "$SCRIPT_DIR/config" ]]; then
    echo -e "${GREEN}✅ 配置目录存在: $SCRIPT_DIR/config${NC}"
else
    echo -e "${RED}❌ 配置目录不存在${NC}"
    exit 1
fi

if [[ -f "$CONFIG_FILE" ]]; then
    echo -e "${GREEN}✅ 统一配置文件存在: $CONFIG_FILE${NC}"
else
    echo -e "${RED}❌ 统一配置文件不存在${NC}"
    exit 1
fi

# 检查配置文件的完整性
 echo -e "\n${YELLOW}检查配置文件内容...${NC}"
required_sections=("[all:vars]" "[docker_servers]" "[compose_servers]" "[mysql_masters]" "[redis_cluster_servers]" "[nacos_cluster_servers]" "[nginx_servers]" "[install_app_servers]")
for section in "${required_sections[@]}"; do
    if grep -q "$section" "$CONFIG_FILE"; then
        echo -e "${GREEN}✅ 配置文件包含必需部分: $section${NC}"
    else
        echo -e "${RED}❌ 配置文件缺少部分: $section${NC}"
        exit 1
    fi
done

# 检查必要目录结构
echo -e "\n${YELLOW}检查目录结构...${NC}"
required_dirs=(
    "closed_login"
    "integration_deployment/ansible_install"
    "integration_deployment/docker_install"
    "integration_deployment/compose_install"
    "integration_deployment/middle_install"
    "integration_deployment/apps_install"
)

for dir in "${required_dirs[@]}"; do
    if [[ -d "$SCRIPT_DIR/$dir" ]]; then
        echo -e "${GREEN}✅ 目录存在: $dir${NC}"
    else
        echo -e "${YELLOW}⚠️  目录不存在: $dir${NC}"
    fi
done

# 检查并修复换行符问题
echo -e "\n${YELLOW}检查换行符格式...${NC}"
if grep -q $'\r$' "$DEPLOY_SCRIPT"; then
    echo -e "${YELLOW}⚠️  检测到CRLF换行符，正在转换为LF...${NC}"
    sed -i 's/\r$//' "$DEPLOY_SCRIPT"
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ 成功将CRLF转换为LF格式${NC}"
    else
        echo -e "${YELLOW}⚠️  无法自动转换换行符，请手动使用文本编辑器转换（如Notepad++的编辑->文档格式转换）${NC}"
    fi
else
    echo -e "${GREEN}✅ 换行符格式正确（LF）${NC}"
fi

# 检查脚本语法
echo -e "\n${YELLOW}检查脚本语法...${NC}"
if bash -n "$DEPLOY_SCRIPT"; then
    echo -e "${GREEN}✅ 脚本语法正确${NC}"
else
    echo -e "${RED}❌ 脚本语法错误${NC}"
    echo -e "${YELLOW}提示：如果错误信息包含'\r'字符，请确保文件使用LF而非CRLF换行符${NC}"
    exit 1
fi

# 检查函数定义
echo -e "\n${YELLOW}检查脚本函数...${NC}"
required_functions=(
    "setup_ssh_no_password"
    "setup_ansible_environment"
    "deploy_docker_environment"
    "deploy_middleware"
    "deploy_applications"
    "check_deployment_status"
)

for func in "${required_functions[@]}"; do
    if grep -q "^$func()" "$DEPLOY_SCRIPT"; then
        echo -e "${GREEN}✅ 函数存在: $func${NC}"
    else
        echo -e "${RED}❌ 函数不存在: $func${NC}"
        exit 1
    fi
done

# 检查Ansible剧本文件
echo -e "\n${YELLOW}检查Ansible剧本文件...${NC}"
playbooks=(
    "integration_deployment/docker_install/ansible_bash/install_docker_ansible.yml"
    "integration_deployment/compose_install/deploy_docker_compose.yml"
    "integration_deployment/middle_install/deploy_mysql_cluster.yml"
    "integration_deployment/middle_install/deploy_redis_cluster.yml"
    "integration_deployment/middle_install/deploy_nacos_cluster.yml"
    "integration_deployment/middle_install/deploy_nginx_cluster.yml"
    "integration_deployment/middle_install/deploy_keepalived.yml"
    "integration_deployment/apps_install/site.yml"
)

found_playbooks=0
for playbook in "${playbooks[@]}"; do
    if [[ -f "$SCRIPT_DIR/$playbook" ]]; then
        echo -e "${GREEN}✅ 剧本文件存在: $playbook${NC}"
        ((found_playbooks++))
    else
        echo -e "${YELLOW}⚠️  剧本文件不存在: $playbook${NC}"
    fi
done

echo -e "\n找到 $found_playbooks 个Ansible剧本文件"

# 检查依赖工具
echo -e "\n${YELLOW}检查系统依赖...${NC}"
required_tools=("ansible" "ssh" "scp" "docker" "docker-compose")
available_tools=0

for tool in "${required_tools[@]}"; do
    if command -v "$tool" &> /dev/null; then
        echo -e "${GREEN}✅ 工具可用: $tool${NC}"
        ((available_tools++))
    else
        echo -e "${YELLOW}⚠️  工具不可用: $tool${NC}"
    fi
done

echo -e "\n可用工具: $available_tools/${#required_tools[@]}"

# 生成验证报告
echo -e "\n${BLUE}========================================${NC}"
echo -e "${BLUE}  验证报告${NC}"
echo -e "${BLUE}========================================${NC}"

if [[ $available_tools -ge 2 ]]; then
    echo -e "${GREEN}✅ 部署脚本基本配置正确${NC}"
    echo -e "${GREEN}✅ 可以运行 ./deploy_all.sh 开始部署${NC}"
    echo ""
    echo -e "${YELLOW}建议:${NC}"
    echo "1. 首次部署前请仔细阅读 README_UNIFIED.md"
    echo "2. 确保服务器网络连通性和SSH免密配置"
    echo "3. 在测试环境先进行完整验证"
    echo "4. 部署过程中关注日志文件输出"
else
    echo -e "${RED}❌ 缺少必要的系统依赖工具${NC}"
    echo -e "${YELLOW}请安装缺少的工具后重新验证${NC}"
fi

echo ""
echo -e "${BLUE}验证完成！${NC}"