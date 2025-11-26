#!/bin/bash

# 检查MySQL服务是否正常运行
MYSQL_USER="root"
MYSQL_PASSWORD="{{ mysql_root_pass }}"
MYSQL_HOST="localhost"
MYSQL_PORT="3306"

# 尝试连接MySQL
mysql -u${MYSQL_USER} -p${MYSQL_PASSWORD} -h${MYSQL_HOST} -P${MYSQL_PORT} -e "SELECT 1" > /dev/null 2>&1

if [ $? -eq 0 ]; then
    # 检查是否为主节点
    IS_MASTER=$(mysql -u${MYSQL_USER} -p${MYSQL_PASSWORD} -h${MYSQL_HOST} -P${MYSQL_PORT} -e "SHOW SLAVE STATUS\G" 2>/dev/null | grep -c "Slave_IO_Running: Yes")
    if [ "$IS_MASTER" -eq 0 ]; then
        exit 0
    else
        # 如果是从节点且复制正常，也返回成功
        exit 0
    fi
else
    # 如果MySQL连接失败，尝试启动MySQL容器
    docker start mysql > /dev/null 2>&1
    sleep 3
    # 再次检查MySQL状态
    mysql -u${MYSQL_USER} -p${MYSQL_PASSWORD} -h${MYSQL_HOST} -P${MYSQL_PORT} -e "SELECT 1" > /dev/null 2>&1
    exit $?
fi