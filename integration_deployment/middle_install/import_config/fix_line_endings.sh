#!/bin/bash

# 修复Windows/Linux换行符不兼容问题
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_FILE="import_nacos.sh"
CONFIG_FILE="nacos.cfg"

echo "正在修复脚本文件换行符格式..."

# 修复导入脚本
if [ -f "$SCRIPT_DIR/$SCRIPT_FILE" ]; then
    echo "修复 $SCRIPT_FILE 换行符格式..."
    sed -i 's/\r$//' "$SCRIPT_DIR/$SCRIPT_FILE"
    chmod +x "$SCRIPT_DIR/$SCRIPT_FILE"
    echo "✓ $SCRIPT_FILE 修复完成"
else
    echo "✗ $SCRIPT_FILE 不存在"
fi

# 修复配置文件
if [ -f "$SCRIPT_DIR/$CONFIG_FILE" ]; then
    echo "修复 $CONFIG_FILE 换行符格式..."
    sed -i 's/\r$//' "$SCRIPT_DIR/$CONFIG_FILE"
    echo "✓ $CONFIG_FILE 修复完成"
else
    echo "✗ $CONFIG_FILE 不存在"
fi

echo "换行符修复完成！"