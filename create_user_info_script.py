import os
import random
import string
import sys

def generate_random_filename(extension=".ps1"):
    """生成随机文件名"""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def create_powershell_user_info_script():
    """创建PowerShell脚本来获取当前用户信息"""
    # PowerShell脚本内容
    ps_script_content = '''# 获取当前用户信息
Write-Host "当前用户信息："

# 获取用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取用户域（如果适用）
$userdomain = $env:USERDOMAIN
Write-Host "用户域: $userdomain"

# 获取用户全名（如果可用）
$fullname = (Get-WmiObject -Class Win32_ComputerSystem).UserName
Write-Host "用户全名: $fullname"

# 获取用户SID
$sid = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").SID
Write-Host "用户SID: $sid"

# 获取用户配置文件路径
$userprofile = $env:USERPROFILE
Write-Host "用户配置文件路径: $userprofile"

# 获取当前工作目录
$currentdir = Get-Location
Write-Host "当前目录: $currentdir"

Write-Host "脚本执行完成！"
'''

    # 生成随机文件名
    random_filename = generate_random_filename(".ps1")
    
    # 写入PowerShell脚本文件
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(ps_script_content)
    
    print(f"PowerShell脚本已创建：{random_filename}")
    print("脚本内容：")
    print(ps_script_content)
    
    return random_filename

if __name__ == "__main__":
    create_powershell_user_info_script()