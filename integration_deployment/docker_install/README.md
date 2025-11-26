# Docker 批量离线安装工具说明文档

## 目录

- 简介
- 目录结构
- 前置条件
- 使用步骤
- 常见问题

------

## 简介

该工具用于通过 Ansible 批量在多台服务器上离线安装 Docker，并将数据目录指定到 `/data/docker_home`。支持自动配置服务依赖、权限设置和数据目录迁移，适用于无网络环境或需要统一部署的场景。

This tool is used to batch offline install Docker on multiple servers via Ansible, with the data directory specified to `/data/docker_home`. It supports automatic configuration of service dependencies, permission settings, and data directory migration, suitable for offline environments or unified deployment scenarios.

------

## 目录结构

```plaintext
/data/integration_deployment/docker_install/
├── ansible_bash/                 # 脚本目录
│   ├── clean_docker_temp.sh      # 清理临时脚本（内部使用）
│   ├── docker_server_config.ini  # 主机清单配置
│   ├── error_clean_old_docker.sh # 清理旧环境脚本
│   └── install_docker_ansible.yml # 安装主剧本
└── docker_package/               # 安装包目录
    └── docker-24.0.6.tgz         # Docker离线安装包
```

------

## 前置条件

1. **控制节点**：
   - 已安装 Ansible（推荐 2.9+ 版本）
   - 能通过 SSH 免密登录所有目标主机（`ssh root@目标IP` 无需密码）
2. **目标主机**：
   - 操作系统：CentOS/RHEL 7+ 或兼容系统
   - 已创建 `/data` 目录（用于存储 Docker 数据）
   - 关闭或配置好防火墙，允许内部通信
3. **安装包**：
   - `docker-24.0.6.tgz` 已放入 `docker_package` 目录

**Prerequisites**

1. **Control Node**:
   - Ansible installed (version 2.9+ recommended)
   - Password-free SSH access to all target hosts (`ssh root@target_ip` without password)
2. **Target Hosts**:
   - OS: CentOS/RHEL 7+ or compatible systems
   - `/data` directory created (for Docker data storage)
   - Firewall disabled or configured to allow internal communication
3. **Installation Package**:
   - `docker-24.0.6.tgz` placed in `docker_package` directory

------

## 使用步骤

### 1. 清理旧环境（首次安装可跳过）

```bash
# 进入脚本目录
cd /data/integration_deployment/docker_install/ansible_bash

# 添加执行权限
chmod +x error_clean_old_docker.sh clean_docker_temp.sh

# 执行清理（会删除所有主机上的旧Docker组件）
./error_clean_old_docker.sh
```

### 2. 配置主机清单

编辑 `docker_server_config.ini`，添加目标主机信息：

```ini
server-194 ansible_host=10.110.60.194 ansible_user=root
server-195 ansible_host=10.110.60.195 ansible_user=root
# 格式：主机名 ansible_host=IP地址 ansible_user=登录用户（默认root）
```

### 3. 执行安装

```bash
# 执行安装剧本
ansible-playbook -i docker_server_config.ini install_docker_ansible.yml
```

### 4. 验证安装结果

```bash
# 检查所有主机的Docker状态
ansible all -i docker_server_config.ini -m command -a "docker info | grep 'Docker Root Dir'"
```

成功输出应为：`Docker Root Dir: /data/docker_home`

**Usage Steps**

### 1. Clean Up Old Environment (Skip for first installation)

```bash
cd /data/integration_deployment/docker_install/ansible_bash
chmod +x error_clean_old_docker.sh clean_docker_temp.sh
./error_clean_old_docker.sh
```

### 2. Configure Host Inventory

Edit `docker_server_config.ini` and add target hosts:

```ini
server-194 ansible_host=10.110.60.194 ansible_user=root
server-195 ansible_host=10.110.60.195 ansible_user=root
# Format: hostname ansible_host=IP_address ansible_user=login_user (default root)
```

### 3. Run Installation

```bash
ansible-playbook -i docker_server_config.ini install_docker_ansible.yml
```

### 4. Verify Installation

```bash
ansible all -i docker_server_config.ini -m command -a "docker info | grep 'Docker Root Dir'"
```

Successful output: `Docker Root Dir: /data/docker_home`

------

## 常见问题

1. **Q: 执行清理脚本时提示 “连接失败”？**

   A: 检查控制节点到目标主机的免密登录是否正常，确保 `ssh root@目标IP` 可直接登录。

2. **Q: 安装时提示 “二进制文件不存在”？**

   A: 确认 `docker-24.0.6.tgz` 已正确放入 `docker_package` 目录，且文件名与剧本中版本一致。

3. **Q: Docker 启动失败，提示 “无法连接到守护进程”？**

   A: 检查 `containerd` 服务是否正常运行：`systemctl status containerd`，若异常需重新执行安装。

**FAQ**

1. **Q: "Connection failed" when running cleanup script?**

   A: Check password-free SSH access from control node to target hosts. Ensure `ssh root@target_ip` works without password.

2. **Q: "Binary file not found" during installation?**

   A: Verify `docker-24.0.6.tgz` is in `docker_package` directory and matches the version in the playbook.

3. **Q: Docker fails to start with "Cannot connect to daemon"?**

   A: Check if `containerd` service is running: `systemctl status containerd`. Re-run installation if abnormal.