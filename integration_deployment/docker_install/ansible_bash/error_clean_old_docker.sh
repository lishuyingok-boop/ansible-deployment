#!/bin/bash
# 修正后的清理脚本：通过传输临时文件执行清理

set -e

# 检查Ansible
if ! command -v ansible &> /dev/null; then
    echo "错误：未安装Ansible，请先安装！"
    exit 1
fi

# 主机清单和临时脚本路径
INVENTORY="docker_server_config.ini"
TEMP_SCRIPT="clean_docker_temp.sh"

# 检查文件是否存在
if [ ! -f "$INVENTORY" ]; then
    echo "错误：未找到 $INVENTORY！"
    exit 1
fi
if [ ! -f "$TEMP_SCRIPT" ]; then
    echo "错误：未找到临时脚本 $TEMP_SCRIPT！"
    exit 1
fi

echo "===== 开始清理所有主机的旧Docker环境 ====="

# 步骤1：将临时清理脚本传输到所有目标主机
ansible all -i "$INVENTORY" -m copy -a "src=$TEMP_SCRIPT dest=/tmp/$TEMP_SCRIPT mode=0755"

# 步骤2：在目标主机上执行清理脚本
ansible all -i "$INVENTORY" -m shell -a "/tmp/$TEMP_SCRIPT"

# 步骤3：删除目标主机上的临时脚本
ansible all -i "$INVENTORY" -m file -a "path=/tmp/$TEMP_SCRIPT state=absent"

echo "===== 所有主机旧Docker环境清理完成 ====="
