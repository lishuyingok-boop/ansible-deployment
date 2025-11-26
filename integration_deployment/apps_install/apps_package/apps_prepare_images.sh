#!/bin/bash

# 帮助信息函数
show_help() {
  echo "用法: $0 [选项]"
  echo "选项:"
  echo "  all                      下载所有镜像"
  echo "  <镜像完整名称>            下载指定的单个镜像，例如:"
  echo "                          $0 k8s-t0.tencentcloudcr.com/aits/aits-prod/tbd-gateway:stand-prod-v2.5.1.1-v2.2.1"
  echo "  -h, --help               显示此帮助信息"
  exit 0
}

# 镜像列表
# 腾讯云 生产版本控制
# 统一登录核心 unified-login-core config-center x
STAND_ULC_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.5.1
# 数据集成平台 data-integration-os x
STAND_DIO_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.5.1
# 微服务-日志服务 micro-log-service x
STAND_MLS_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.1.3
# 微服务-单点适配 micro-point-adapter x
STAND_MPA_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.3.5
# 微服务-标准质子 Sophon micro-standard-sophon sophon-application-service x
STAND_MSS_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.5.1
# 微服务-干线服务 micro-trunk-line x
STAND_MTL_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.3.1.1
# 微服务-yoco服务 micro-yoco-service x
STAND_MYS_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.2.2
# 网关服务 tbd-gateway x
STAND_TG_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.2.1
# 信号机 20999协议 micro-ccu-20999
STAND_MCCU20999_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.5.1
#------------------- 算法 ------------------- 
# 静态节点控制 scopt-line-control
SCOPT_SLC_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.3.0
# 静态节点节点控制 scopt-node-control
SCOPT_SNC_BUILD_NUMBER=stand-prod-v2.5.1.1-v2.3.0 
# 静态节点日计划 scopt-line-day-plan
#SCOPT_SLD_BUILD_NUMBER=v2.3
# 静态节点静态节点 scopt-static-node  
#SCOPT_SSN_BUILD_NUMBER=v2.3

# 定义所有镜像列表
ALL_IMAGES=(
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/unified-login-core:${STAND_ULC_BUILD_NUMBER}"
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/data-intergration-os:${STAND_DIO_BUILD_NUMBER}"
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/micro-ccu-20999:${STAND_MCCU20999_BUILD_NUMBER}"
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/micro-log-service:${STAND_MLS_BUILD_NUMBER}"
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/micro-point-adapter:${STAND_MPA_BUILD_NUMBER}"
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/micro-standard-sophon:${STAND_MSS_BUILD_NUMBER}"
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/micro-trunk-line:${STAND_MTL_BUILD_NUMBER}"
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/micro-yoco-service:${STAND_MYS_BUILD_NUMBER}"
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/scopt-line-control:${SCOPT_SLC_BUILD_NUMBER}"
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/scopt-node-control:${SCOPT_SNC_BUILD_NUMBER}"
  "k8s-t0.tencentcloudcr.com/aits/aits-prod/tbd-gateway:${STAND_TG_BUILD_NUMBER}"
)

# 保存地址
imagefile="/data/ansible_deployment/integration_deployment/apps_install/apps_package"
#imagefile="/d/workspace/ansible-deployment/integration_deployment/apps_install/apps_package"

# 创建镜像存放目录
mkdir -p "$imagefile" 2>/dev/null || true
cd "$imagefile" 2>/dev/null || echo "警告: 无法切换到目录 $imagefile"

# 命令行参数处理
if [ $# -eq 0 ]; then
  echo "错误: 请指定操作模式"
  show_help
fi

# 处理参数
case "$1" in
  -h|--help)
    show_help
    ;;
  all)
    # 设置要处理的镜像为所有镜像
    IMAGES_TO_PROCESS=("${ALL_IMAGES[@]}")
    echo "准备下载所有镜像..."
    ;;
  *)
    # 设置要处理的镜像为指定的单个镜像
    IMAGES_TO_PROCESS=("$1")
    echo "准备下载指定镜像: $1"
    ;;
esac

# 检查docker命令是否可用
if ! command -v docker &> /dev/null; then
  echo "错误: 未找到docker命令，请确保已安装Docker并将其添加到PATH"
  exit 1
fi

# 下载并保存镜像函数
download_and_save_image() {
  local img="$1"
  # 提取镜像名作为文件名（替换特殊字符）
  local filename=$(echo "$img" | tr '/:' '-')".tar"
  
  echo "正在下载镜像: $img..."
  if docker pull "$img"; then
    echo "正在保存镜像到: $filename..."
    if docker save -o "$filename" "$img"; then
      echo "✅ 镜像 $img 下载并保存成功"
      return 0
    else
      echo "❌ 保存镜像 $img 失败"
      return 1
    fi
  else
    echo "❌ 下载镜像 $img 失败"
    return 1
  fi
}

# 处理镜像下载
failed_images=()
for img in "${IMAGES_TO_PROCESS[@]}"; do
  if ! download_and_save_image "$img"; then
    failed_images+=("$img")
  fi
  echo "----------------------------------------"
done

# 输出总结
echo "镜像下载和保存操作完成"
echo "保存位置: $imagefile"

if [ ${#failed_images[@]} -eq 0 ]; then
  echo "✅ 所有镜像操作成功完成"
else
  echo "❌ 以下镜像操作失败:"
  for img in "${failed_images[@]}"; do
    echo "  - $img"
  done
  exit 1
fi
