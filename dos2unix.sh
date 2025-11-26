#!/bin/bash
set -e

# 检查并安装 dos2unix（转换工具）
if ! command -v dos2unix &> /dev/null; then
    echo "������ dos2unix 未安装，正在自动安装..."
    if [[ -f /etc/debian_version ]]; then
        apt update && apt install -y dos2unix  # Ubuntu/Debian
    elif [[ -f /etc/redhat-release ]]; then
        yum install -y dos2unix  # CentOS/RHEL
    else
        echo "❌ 未识别的系统，无法自动安装 dos2unix，请手动安装后重试"
        exit 1
    fi
fi

# 递归批量转换所有 .sh 脚本（CRLF → LF）
echo "������ 开始递归转换当前目录及子目录下所有 .sh 脚本的换行符..."
find . -type f -name "*.sh" -exec dos2unix {} \;

# 验证转换结果（统计转换的文件数）
converted_files=$(find . -type f -name "*.sh" | wc -l)

echo -e "\n✅ 转换完成！共处理 $converted_files 个 .sh 脚本"
echo "������ 所有脚本已转为 Linux 格式（LF 换行符），可正常执行"
