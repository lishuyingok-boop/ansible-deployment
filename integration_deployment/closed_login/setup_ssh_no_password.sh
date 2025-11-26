#!/bin/bash
set -e  # 脚本执行出错时立即退出

##############################################################################
# 配置参数（需根据实际情况修改）
##############################################################################
# 机器信息配置文件路径（与第一步创建的文件对应）
CONFIG_FILE="/data/integration_deployment/closed_login/servers_config.csv"
# 临时公钥汇总文件（脚本结束后自动删除）
TEMP_PUBKEY_FILE="./all_ssh_pubkeys.tmp"


##############################################################################
# 第一步：检查依赖和配置文件
##############################################################################
echo "=== 1. 检查依赖和配置文件 ==="

# 检查sshpass是否安装
if ! command -v sshpass &> /dev/null; then
    echo "错误：未安装sshpass！请先执行以下命令安装："
    echo "暂未定义，联系管理员"
    exit 1
fi

# 检查配置文件是否存在
if [ ! -f "$CONFIG_FILE" ]; then
    echo "错误：配置文件 $CONFIG_FILE 不存在！"
    exit 1
fi

# 读取配置文件（跳过注释和空行），并检查格式
SERVERS=()
while IFS=, read -r ip user pass; do
    # 跳过注释行（#开头）和空行
    if [[ "$ip" =~ ^# || -z "$ip" ]]; then
        continue
    fi
    # 检查每行是否有3个字段（IP/用户名/密码）
    if [ -z "$user" ] || [ -z "$pass" ]; then
        echo "错误：配置文件 $CONFIG_FILE 格式错误！请确保每行格式为：IP,用户名,密码"
        exit 1
    fi
    SERVERS+=("$ip:$user:$pass")
done < "$CONFIG_FILE"

# 检查是否读取到机器信息
if [ ${#SERVERS[@]} -eq 0 ]; then
    echo "错误：配置文件 $CONFIG_FILE 中未找到有效机器信息！"
    exit 1
fi

echo "成功读取到 ${#SERVERS[@]} 台机器的信息"


##############################################################################
# 第二步：在所有机器上生成SSH密钥对（若未存在）
##############################################################################
echo -e "\n=== 2. 在所有机器上生成SSH密钥对 ==="

# 先在「本地控制机」生成密钥（若未存在）
if [ ! -f ~/.ssh/id_rsa ]; then
    echo "本地控制机未找到SSH密钥，正在生成..."
    ssh-keygen -t rsa -N "" -f ~/.ssh/id_rsa  # -N "" 表示无密码，-f 指定密钥路径
else
    echo "本地控制机已存在SSH密钥，跳过生成"
fi

# 在「所有目标机器」上生成密钥（若未存在）
for server in "${SERVERS[@]}"; do
    # 拆分IP、用户名、密码
    ip=$(echo "$server" | cut -d: -f1)
    user=$(echo "$server" | cut -d: -f2)
    pass=$(echo "$server" | cut -d: -f3)

    echo -e "\n处理机器:$user@$ip"
    # 检查目标机器是否已存在密钥，不存在则生成
    sshpass -p "$pass" ssh -o StrictHostKeyChecking=no "$user@$ip" << 'EOF'
        if [ ! -f ~/.ssh/id_rsa ]; then
            echo "目标机器未找到SSH密钥，正在生成..."
            ssh-keygen -t rsa -N "" -f ~/.ssh/id_rsa
        else
            echo "目标机器已存在SSH密钥，跳过生成"
        fi
EOF
done


##############################################################################
# 第三步：收集所有机器的公钥到临时文件
##############################################################################
echo -e "\n=== 3. 收集所有机器的公钥 ==="

# 先清空临时公钥文件（若已存在）
> "$TEMP_PUBKEY_FILE"

# 收集「本地控制机」的公钥
echo "收集本地控制机公钥..."
cat ~/.ssh/id_rsa.pub >> "$TEMP_PUBKEY_FILE"

# 收集「所有目标机器」的公钥
for server in "${SERVERS[@]}"; do
    ip=$(echo "$server" | cut -d: -f1)
    user=$(echo "$server" | cut -d: -f2)
    pass=$(echo "$server" | cut -d: -f3)

    echo "收集机器 $user@$ip 的公钥..."
    # 通过sshpass获取目标机器公钥，并追加到临时文件
    sshpass -p "$pass" ssh -o StrictHostKeyChecking=no "$user@$ip" "cat ~/.ssh/id_rsa.pub" >> "$TEMP_PUBKEY_FILE"
done

echo "公钥收集完成，共 $(wc -l < "$TEMP_PUBKEY_FILE") 个公钥"


##############################################################################
# 第四步：将汇总公钥分发到所有机器的authorized_keys
##############################################################################
echo -e "\n=== 4. 分发公钥到所有机器 ==="

for server in "${SERVERS[@]}"; do
    ip=$(echo "$server" | cut -d: -f1)
    user=$(echo "$server" | cut -d: -f2)
    pass=$(echo "$server" | cut -d: -f3)

    echo -e "\n处理机器：$user@$ip"
    # 1. 备份原authorized_keys（若存在）
    sshpass -p "$pass" ssh "$user@$ip" "cp ~/.ssh/authorized_keys ~/.ssh/authorized_keys.bak 2>/dev/null || true"
    # 2. 将临时公钥文件写入目标机器的authorized_keys
    sshpass -p "$pass" scp "$TEMP_PUBKEY_FILE" "$user@$ip:~/.ssh/authorized_keys"
    # 3. 设置权限（SSH要求：.ssh目录700，authorized_keys600，否则免密失效）
    sshpass -p "$pass" ssh "$user@$ip" "chmod 700 ~/.ssh && chmod 600 ~/.ssh/authorized_keys"
    echo "机器 $user@$ip 公钥分发完成"
done

# 分发本地控制机的authorized_keys（若本地也需参与互相免密）
cp ~/.ssh/authorized_keys ~/.ssh/authorized_keys.bak 2>/dev/null || true
cat "$TEMP_PUBKEY_FILE" > ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
echo -e "\n本地控制机公钥配置完成"


##############################################################################
# 第五步：验证免密登录
##############################################################################
echo -e "\n=== 5. 验证免密登录 ==="

# 验证本地控制机到所有目标机器的免密登录
for server in "${SERVERS[@]}"; do
    ip=$(echo "$server" | cut -d: -f1)
    user=$(echo "$server" | cut -d: -f2)

    echo -e "\n测试 $user@$ip 免密登录..."
    # 执行简单命令（echo Success），若无需密码则成功
    if ssh "$user@$ip" "echo Success" &> /dev/null; then
        echo "✅ $user@$ip 免密登录成功！"
    else
        echo "❌ $user@$ip 免密登录失败，请检查配置！"
    fi
done

# （可选）验证目标机器之间的免密登录（以两台机器为例，如需全量验证可扩展）
if [ ${#SERVERS[@]} -ge 2 ]; then
    # 取前两台机器做交叉验证
    server1=${SERVERS[0]}
    server2=${SERVERS[1]}
    ip1=$(echo "$server1" | cut -d: -f1)
    user1=$(echo "$server1" | cut -d: -f2)
    ip2=$(echo "$server2" | cut -d: -f1)
    user2=$(echo "$server2" | cut -d: -f2)

    echo -e "\n测试 $user1@$ip1 到 $user2@$ip2 的免密登录..."
    if ssh "$user1@$ip1" "ssh -o StrictHostKeyChecking=no $user2@$ip2 'echo Success'" &> /dev/null; then
        echo "✅ $user1@$ip1 -> $user2@$ip2 免密登录成功！"
    else
        echo "❌ $user1@$ip1 -> $user2@$ip2 免密登录失败，请检查配置！"
    fi
fi


##############################################################################
# 清理临时文件
##############################################################################
echo -e "\n=== 6. 清理临时文件 ==="
rm -f "$TEMP_PUBKEY_FILE"
echo "临时公钥文件 $TEMP_PUBKEY_FILE 已删除"

echo -e "\n=== 所有操作完成！请确认免密登录验证结果 ==="
