#!/bin/bash
# 目标主机上的临时清理脚本

# 停止服务
systemctl stop docker.service || true
systemctl stop docker.socket || true
systemctl stop containerd.service || true

# 禁用服务
systemctl disable docker.service || true
systemctl disable docker.socket || true
systemctl disable containerd.service || true

# 删除服务文件
rm -f /etc/systemd/system/docker.service
rm -f /etc/systemd/system/docker.socket
rm -f /etc/systemd/system/containerd.service

# 删除二进制文件
rm -f /usr/bin/docker
rm -f /usr/bin/dockerd
rm -f /usr/bin/containerd
rm -f /usr/bin/containerd-shim
rm -f /usr/bin/containerd-shim-runc-v2
rm -f /usr/bin/ctr
rm -f /usr/bin/runc
rm -f /usr/bin/docker-proxy

# 删除配置文件
rm -rf /etc/docker
rm -rf /etc/containerd

# 清空数据目录
if [ -d "/data/docker_home" ]; then
    rm -rf /data/docker_home/*
fi

# 删除套接字文件
rm -f /var/run/docker.sock
rm -f /run/containerd/containerd.sock

# 重新加载systemd
systemctl daemon-reload
