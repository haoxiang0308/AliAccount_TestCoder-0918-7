#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：Assistant
# 日期：$(date +%Y-%m-%d)

echo "系统内存使用情况报告"
echo "====================="
echo "生成时间: $(date)"
echo ""

# 使用free命令获取内存信息
echo "内存使用详情："
free -h

echo ""
echo "内存使用百分比："
# 获取内存使用百分比
mem_percentage=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo "内存使用率: $mem_percentage"

echo ""
echo "详细内存信息："
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "交换分区信息："
swapon --show

echo ""
echo "内存使用最高的进程："
ps aux --sort=-%mem | head -n 11

# 生成随机文件名
random_filename=$(mktemp --suffix=.sh)

# 将当前脚本内容保存到随机命名的文件
cp "$0" "$random_filename"

echo ""
echo "当前脚本已保存到随机命名的文件: $random_filename"