#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：Assistant
# 日期：$(date)

echo "系统内存使用情况报告"
echo "生成时间：$(date)"
echo "----------------------------------------"

# 显示内存使用情况
echo "内存使用概况："
free -h

echo ""
echo "详细内存信息："
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "内存使用率最高的进程："
ps aux --sort=-%mem | head -10

echo ""
echo "完成内存检查报告"