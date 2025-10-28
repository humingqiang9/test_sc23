#!/bin/bash

# 创建一个随机命名的内存检查脚本文件

# 生成随机文件名
RANDOM_FILENAME="memory_check_$(date +%s)_$$.sh"

# 将内存检查脚本内容写入随机命名的文件
cat > "/workspace/$RANDOM_FILENAME" << 'EOF'
#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：AI Assistant
# 日期：$(date)

echo "系统内存使用情况报告"
echo "========================"
echo "时间：$(date)"
echo ""

# 显示内存使用情况（以人类可读格式）
echo "内存使用详情："
free -h
echo ""

# 显示交换分区使用情况
echo "交换分区使用情况："
swapon --show
if [ $? -ne 0 ]; then
    echo "没有启用交换分区"
fi
echo ""

# 显示内存使用百分比
MEM_TOTAL=$(free | grep '^Mem:' | awk '{print $2}')
MEM_USED=$(free | grep '^Mem:' | awk '{print $3}')
MEM_PERCENTAGE=$(echo "scale=2; $MEM_USED * 100 / $MEM_TOTAL" | bc)
echo "内存使用率：${MEM_PERCENTAGE}%"
echo ""

# 根据内存使用情况给出建议
if (( $(echo "$MEM_PERCENTAGE > 80" | bc -l) )); then
    echo "⚠️  警告：内存使用率较高，可能需要优化或增加内存"
elif (( $(echo "$MEM_PERCENTAGE > 60" | bc -l) )); then
    echo "⚠️  注意：内存使用率中等偏高"
else
    echo "✅ 内存使用正常"
fi
EOF

# 设置脚本执行权限
chmod +x "/workspace/$RANDOM_FILENAME"

echo "已创建内存检查脚本：$RANDOM_FILENAME"
echo "脚本位置：/workspace/$RANDOM_FILENAME"