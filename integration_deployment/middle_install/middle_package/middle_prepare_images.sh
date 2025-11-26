#!/bin/bash
# 镜像列表（腾讯云仓库地址）
IMAGES=(
  "k8s-t0.tencentcloudcr.com/k8s/mysql:8.0.36"
  "k8s-t0.tencentcloudcr.com/k8s/redis:6.2"
  "k8s-t0.tencentcloudcr.com/k8s/nacos-server:v2.4.3"
  "k8s-t0.tencentcloudcr.com/k8s/nginx:1.26"
)

# 保存地址
#imagefile="/data/integration_deployment/middle_install/middle_package"
imagefile="/d/workspace/ansible-deployment/integration_deployment/middle_install/middle_package"
# 创建镜像存放目录
mkdir -p $imagefile
cd $imagefile

# 下载并保存镜像
for img in "${IMAGES[@]}"; do
  # 提取镜像名作为文件名（替换特殊字符）
  filename=$(echo "$img" | tr '/:' '-')".tar"
  echo "Downloading $img..."
  docker pull "$img"
  echo "Saving to $filename..."
  docker save -o "$filename" "$img"
done

echo "所有镜像已保存到 $imagefile"
