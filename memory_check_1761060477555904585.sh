#!/bin/bash

# 检查系统内存使用情况的脚本

echo "系统内存使用情况报告"
echo "生成时间: $(date)"
echo "=================================="

# 显示总的内存信息
echo "总内存信息:"
free -h

echo ""
echo "=================================="
echo "详细内存信息 (/proc/meminfo):"
echo "=================================="
cat /proc/meminfo

echo ""
echo "=================================="
echo "内存使用百分比:"
echo "=================================="
total_mem=$(free | grep Mem | awk '{print $2}')
used_mem=$(free | grep Mem | awk '{print $3}')
if [ $total_mem -gt 0 ]; then
    mem_percent=$(echo "scale=2; $used_mem * 100 / $total_mem" | bc)
    echo "内存使用率: ${mem_percent}%"
else
    echo "无法计算内存使用率"
fi

echo ""
echo "=================================="
echo "内存使用最高的前10个进程:"
echo "=================================="
ps aux --sort=-%mem | head -11

echo ""
echo "检查完成。"