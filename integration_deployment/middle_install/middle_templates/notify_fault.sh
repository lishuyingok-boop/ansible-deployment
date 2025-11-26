#!/bin/bash

# keepalived节点出现故障时的通知脚本

TYPE="$1"
NAME="$2"
STATE="$3"

LOG_FILE="/var/log/keepalived/keepalived-notify.log"

# 确保日志目录存在
mkdir -p $(dirname $LOG_FILE)

# 记录状态变化
echo "$(date '+%Y-%m-%d %H:%M:%S') - $TYPE $NAME $STATE" >> $LOG_FILE

# 执行故障节点相关操作
if [ "$STATE" = "FAULT" ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') - 节点进入故障状态，需要检查系统" >> $LOG_FILE
    
    # 记录系统状态信息
    echo "--- 系统负载信息 ---" >> $LOG_FILE
    uptime >> $LOG_FILE
    
    echo "--- 内存使用情况 ---" >> $LOG_FILE
    free -m >> $LOG_FILE
    
    echo "--- 磁盘使用情况 ---" >> $LOG_FILE
    df -h >> $LOG_FILE
    
    # 如果是MySQL实例，检查MySQL状态
    if [[ "$NAME" == *"VI_1"* ]]; then
        echo "--- MySQL服务状态 ---" >> $LOG_FILE
        docker ps | grep mysql >> $LOG_FILE 2>&1 || echo "MySQL容器未运行" >> $LOG_FILE
    fi
    
    # 如果是Nginx实例，检查Nginx状态
    if [[ "$NAME" == *"VI_2"* ]]; then
        echo "--- Nginx服务状态 ---" >> $LOG_FILE
        docker ps | grep nginx >> $LOG_FILE 2>&1 || echo "Nginx容器未运行" >> $LOG_FILE
    fi
fi

exit 0