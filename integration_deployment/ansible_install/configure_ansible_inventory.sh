#!/bin/bash
set -e
set -x  # 调试输出

##############################################################################
# 配置参数
##############################################################################
CONFIG_FILE="/data/ansible_deployment/closed_login/servers_config.csv"               # 服务器配置文件
ANSIBLE_INVENTORY="/etc/ansible/hosts"           # Ansible 默认 inventory 路径
ANSIBLE_CONFIG="/etc/ansible/ansible.cfg"        # Ansible 全局配置文件
CONTROL_NODE_MARKER="ansible_control_node=yes"   # 主节点标记（用于分组）
ANSIBLE_PACKAGE_DIR="/data/ansible_deployment/integration_deployment/ansible_install/ansible_package"  # Ansible RPM包目录

##############################################################################
# 检查并安装 Ansible（如果未安装）
##############################################################################
echo "=== 0. 检查 Ansible 安装状态 ==="

# 检查 ansible 是否已安装
if ! command -v ansible &> /dev/null; then
    echo "Ansible 未安装，开始安装..."
    
    # 检查 RPM 包目录是否存在
    if [ ! -d "$ANSIBLE_PACKAGE_DIR" ]; then
        echo "错误：Ansible 包目录不存在: $ANSIBLE_PACKAGE_DIR"
        exit 1
    fi
    
    # 创建 Ansible 配置目录（如果不存在）
    echo "创建 Ansible 配置目录..."
    sudo mkdir -p /etc/ansible
    
    # 安装所有 RPM 包（按依赖顺序）
    echo "安装 Ansible 及依赖包..."
    # 先安装依赖包
    sudo rpm -ivh "$ANSIBLE_PACKAGE_DIR/python38-3.8.12-1.0.1.module+an8.6.0+10712+26c4c595.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-libs-3.8.12-1.0.1.module+an8.6.0+10712+26c4c595.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-pyyaml-5.4.1-1.module+an8.4.0+10350+05cd822e.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-jinja2-2.10.3-5.module+an8.5.0+10631+0d7705b0.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-markupsafe-1.1.1-6.module+el8.2.0+10148+8d62840d.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-cryptography-2.8-3.module+el8.2.0+10148+8d62840d.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-cffi-1.13.2-3.module+el8.2.0+10148+8d62840d.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-pycparser-2.19-3.module+el8.2.0+10148+8d62840d.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-idna-2.8-6.module+el8.2.0+10148+8d62840d.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-asn1crypto-1.2.0-3.module+el8.2.0+10148+8d62840d.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-six-1.12.0-10.module+an8.4.0+10248+2d89d0e4.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-babel-2.7.0-11.module+an8.5.0+10631+0d7705b0.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-pytz-2019.3-3.module+el8.2.0+10148+8d62840d.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-resolvelib-0.5.4-5.an8.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/perl-Error-0.17025-2.el8.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/perl-TermReadKey-2.37-7.0.1.an8.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/emacs-filesystem-27.2-9.0.1.an8.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/git-core-2.43.5-1.0.1.an8.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/git-core-doc-2.43.5-1.0.1.an8.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/perl-Git-2.43.5-1.0.1.an8.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/git-2.43.5-1.0.1.an8.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-pip-19.3.1-5.module+an8.6.0+10712+26c4c595.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-pip-wheel-19.3.1-5.module+an8.6.0+10712+26c4c595.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-setuptools-41.6.0-5.module+an8.5.0+10631+0d7705b0.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-setuptools-wheel-41.6.0-5.module+an8.5.0+10631+0d7705b0.noarch.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/python38-ply-3.11-10.module+an8.4.0+10248+2d89d0e4.noarch.rpm" --nodeps --force
    
    # 最后安装 Ansible 核心包
    sudo rpm -ivh "$ANSIBLE_PACKAGE_DIR/ansible-core-2.12.2-4.an8_6.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/ansible-test-2.12.2-4.an8_6.x86_64.rpm" --nodeps --force\
                   "$ANSIBLE_PACKAGE_DIR/sshpass-1.09-4.0.1.an8.x86_64.rpm" --nodeps --force
    
    # 验证安装
    if command -v ansible &> /dev/null; then
        echo "✅ Ansible 安装成功！"
        ansible --version
    else
        echo "❌ Ansible 安装失败！"
        exit 1
    fi
else
    echo "✅ Ansible 已安装，版本: $(ansible --version | head -1)"
fi


##############################################################################
# 第一步：读取服务器信息并确定主节点
##############################################################################
echo "=== 1. 读取服务器信息 ==="

# 读取配置文件（IP:用户名）
ALL_SERVERS=()
while IFS=, read -r ip user pass; do
    [[ "$ip" =~ ^# || -z "$ip" ]] && continue  # 跳过注释/空行
    ALL_SERVERS+=("$ip:$user")
done < "$CONFIG_FILE"

# 检查服务器列表
if [ ${#ALL_SERVERS[@]} -eq 0 ]; then
    echo "错误：$CONFIG_FILE 中无有效服务器信息！"
    exit 1
fi

# 主节点（第一台机器）
CONTROL_SERVER=${ALL_SERVERS[0]}
CONTROL_IP=$(echo "$CONTROL_SERVER" | cut -d: -f1)
CONTROL_USER=$(echo "$CONTROL_SERVER" | cut -d: -f2)
echo "Ansible 主节点（控制节点）：$CONTROL_USER@$CONTROL_IP"


##############################################################################
# 第二步：在主节点生成 Ansible Inventory 配置
##############################################################################
echo -e "\n=== 2. 生成 Ansible Inventory 配置 ==="

# 登录主节点，生成 inventory 文件
ssh -o StrictHostKeyChecking=no "$CONTROL_USER@$CONTROL_IP" "
    # 确保 Ansible 配置目录存在
    mkdir -p $(dirname $ANSIBLE_INVENTORY)
    
    # 备份原有 inventory（若存在）
    [ -f $ANSIBLE_INVENTORY ] && cp $ANSIBLE_INVENTORY $ANSIBLE_INVENTORY.bak

    # 生成新的 inventory 内容
    cat > $ANSIBLE_INVENTORY << EOF
# Ansible 自动生成的 inventory 文件
# 主节点（控制节点）
[control]
$CONTROL_IP ansible_user=$CONTROL_USER $CONTROL_NODE_MARKER

# 所有节点（包含主节点）
[all]
EOF

    # 添加所有服务器到 [all] 组
$(
    for server in "${ALL_SERVERS[@]}"; do
        ip=$(echo "$server" | cut -d: -f1)
        user=$(echo "$server" | cut -d: -f2)
        # 主节点额外添加标记，其他节点仅添加 IP 和用户名
        if [ "$ip" = "$CONTROL_IP" ]; then
            echo "echo \"$ip ansible_user=$user $CONTROL_NODE_MARKER\" >> $ANSIBLE_INVENTORY"
        else
            echo "echo \"$ip ansible_user=$user\" >> $ANSIBLE_INVENTORY"
        fi
    done
)

    # 显示生成的 inventory 内容
    echo -e "\n生成的 inventory 文件内容："
    cat $ANSIBLE_INVENTORY
"

echo "✅ Inventory 配置已生成：$ANSIBLE_INVENTORY（主节点上）"


##############################################################################
# 第三步：配置 Ansible 全局参数（优化体验）
##############################################################################
echo -e "\n=== 3. 配置 Ansible 全局参数 ==="

# 在主节点修改 ansible.cfg，优化默认配置
ssh -o StrictHostKeyChecking=no "$CONTROL_USER@$CONTROL_IP" "
    # 确保 Ansible 配置目录存在
    mkdir -p $(dirname $ANSIBLE_CONFIG)

    # 备份原有配置（若存在）
    [ -f $ANSIBLE_CONFIG ] && cp $ANSIBLE_CONFIG $ANSIBLE_CONFIG.bak

    # 写入优化配置
    cat > $ANSIBLE_CONFIG << EOF
[defaults]
# 使用默认 inventory 文件
inventory = $ANSIBLE_INVENTORY
# 关闭主机密钥检查（避免首次连接交互）
host_key_checking = False
# 超时时间（秒）
timeout = 10
# 默认远程用户（inventory 中指定的用户会覆盖此值）
remote_user = $CONTROL_USER
# 输出格式（更易读）
stdout_callback = default

[privilege_escalation]
# 如需 sudo，可开启以下配置
# become = yes
# become_method = sudo
# become_user = root
# become_ask_pass = no
EOF

    echo "生成的 ansible.cfg 内容："
    cat $ANSIBLE_CONFIG
"

echo "✅ Ansible 全局配置已完成：$ANSIBLE_CONFIG（主节点上）"


##############################################################################
# 第四步：验证 Ansible 对所有节点的管理权限
##############################################################################
echo -e "\n=== 4. 验证 Ansible 管理权限 ==="

# 在主节点执行 ansible 命令，测试所有节点连通性
echo "测试主节点对所有服务器的管理权限..."
if ssh -o StrictHostKeyChecking=no "$CONTROL_USER@$CONTROL_IP" "ansible all -m ping"; then
    echo -e "\n=== 验证成功！Ansible 已就绪 ==="
    echo "主节点：$CONTROL_USER@$CONTROL_IP"
    echo "可用命令示例："
    echo "  1. 查看所有节点信息：ansible all -m setup"
    echo "  2. 在所有节点执行命令：ansible all -m command -a 'hostname'"
    echo "  3. 仅在主节点执行命令：ansible control -m command -a 'hostname'"
else
    echo -e "\n❌ 验证失败！请检查免密登录或 inventory 配置"
    exit 1
fi
