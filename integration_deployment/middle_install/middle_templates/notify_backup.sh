#!/bin/bash

# keepalived成为备份节点时的通知脚本

TYPE="$1"
NAME="$2"
STATE="$3"

LOG_FILE="/var/log/keepalived/keepalived-notify.log"

# 确保日志目录存在
mkdir -p $(dirname $LOG_FILE)

# 记录状态变化
echo "$(date '+%Y-%m-%d %H:%M:%S') - $TYPE $NAME $STATE" >> $LOG_FILE

# 执行备份节点相关操作
if [ "$STATE" = "BACKUP" ]; then
    # 如果是MySQL实例，确保MySQL处于从节点状态
    if [[ "$NAME" == *"VI_1"* ]]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - 切换为MySQL备份节点，确保复制状态正常" >> $LOG_FILE
        # 可以在这里添加更多MySQL备份节点相关的操作
    fi
    
    # 如果是Nginx实例，确保Nginx配置正确
    if [[ "$NAME" == *"VI_2"* ]]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - 切换为Nginx备份节点，确保Nginx服务正常" >> $LOG_FILE
        # 可以在这里添加更多Nginx备份节点相关的操作
    fi
fi

exit 0