#!/bin/bash

# 生成随机的PowerShell脚本文件名
random_number=$(shuf -i 1000-9999 -n 1)
timestamp=$(date +"%Y%m%d_%H%M%S")
random_filename="UserInfo_${timestamp}_${random_number}.ps1"

# 获取当前用户信息
username=$(whoami)
hostname=$(hostname)
home_dir=$(echo $HOME)

# 创建PowerShell脚本内容
{
echo "# 保存的用户信息 - 生成时间: $(date)"
echo ""
echo '`$savedUserInfo = @{'
echo "    UserName = '$username'"
echo "    UserDomain = '$(hostname)'"
echo "    ComputerName = '$hostname'"
echo "    UserProfile = '$home_dir'"
echo "    SavedDateTime = '$(date)'"
echo "}"
echo ""
echo 'Write-Host "已保存的用户信息：" -ForegroundColor Green'
echo 'Write-Host "用户名: `$savedUserInfo.UserName"'
echo 'Write-Host "用户域: `$savedUserInfo.UserDomain"'
echo 'Write-Host "计算机名: `$savedUserInfo.ComputerName"'
echo 'Write-Host "用户配置文件路径: `$savedUserInfo.UserProfile"'
echo 'Write-Host "保存时间: `$savedUserInfo.SavedDateTime"'
} > "$random_filename"

echo "PowerShell脚本已生成: $PWD/$random_filename"