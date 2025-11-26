#!/bin/bash

# 检查Nginx服务是否正常运行

# 尝试检查Nginx进程
if pgrep -x "nginx" > /dev/null; then
    # 尝试访问Nginx默认页面
    curl -s -o /dev/null -w "%{http_code}" http://localhost:80 | grep -q "200"
    if [ $? -eq 0 ]; then
        exit 0
    else
        # 如果HTTP状态码不是200，尝试重启Nginx
        docker restart nginx > /dev/null 2>&1
        sleep 3
        # 再次检查HTTP状态
        curl -s -o /dev/null -w "%{http_code}" http://localhost:80 | grep -q "200"
        exit $?
    fi
else
    # 如果Nginx进程不存在，尝试启动Nginx容器
    docker start nginx > /dev/null 2>&1
    sleep 3
    # 再次检查Nginx进程
    pgrep -x "nginx" > /dev/null
    exit $?
fi