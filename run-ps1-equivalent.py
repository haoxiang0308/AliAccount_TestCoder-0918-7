#!/usr/bin/env python3
import os
import random
import datetime

def get_user_info():
    """获取当前用户信息，模拟PowerShell中的$env:USERNAME等环境变量"""
    user_info = {
        'UserName': os.getenv('USER', os.getenv('USERNAME', 'unknown')),
        'UserDomain': os.getenv('HOSTNAME', 'unknown'),
        'ComputerName': os.getenv('HOSTNAME', 'unknown'),
        'UserProfile': os.getenv('HOME', os.getenv('USERPROFILE', '/home')),
        'CurrentDateTime': datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    }
    return user_info

def simulate_powershell_script():
    """模拟PowerShell脚本的行为"""
    # 获取当前用户信息（模拟PowerShell中的操作）
    current_user_info = get_user_info()
    
    # 显示当前用户信息（模拟PowerShell中的Write-Host）
    print("当前用户信息：")
    print(f"用户名: {current_user_info['UserName']}")
    print(f"用户域: {current_user_info['UserDomain']}")
    print(f"计算机名: {current_user_info['ComputerName']}")
    print(f"用户配置文件路径: {current_user_info['UserProfile']}")
    print(f"当前时间: {current_user_info['CurrentDateTime']}")
    
    # 生成随机文件名（模拟PowerShell中的Get-Random和Get-Date -Format）
    timestamp = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
    random_num = random.randint(1000, 9999)
    random_filename = f"UserInfo_{timestamp}_{random_num}.ps1"
    
    # 创建PowerShell脚本内容（模拟PowerShell中的字符串插值）
    script_content = f"""# 保存的用户信息 - 生成时间: {current_user_info['CurrentDateTime']}

`$savedUserInfo = @{{
    UserName = '{current_user_info['UserName']}'
    UserDomain = '{current_user_info['UserDomain']}'
    ComputerName = '{current_user_info['ComputerName']}'
    UserProfile = '{current_user_info['UserProfile']}'
    SavedDateTime = '{current_user_info['CurrentDateTime']}'
}}

Write-Host "已保存的用户信息：" -ForegroundColor Green
Write-Host "用户名: `$savedUserInfo.UserName"
Write-Host "用户域: `$savedUserInfo.UserDomain"
Write-Host "计算机名: `$savedUserInfo.ComputerName"
Write-Host "用户配置文件路径: `$savedUserInfo.UserProfile"
Write-Host "保存时间: `$savedUserInfo.SavedDateTime"
"""
    
    # 保存到文件（模拟PowerShell中的Out-File）
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"用户信息已保存到文件: {random_filename}")

if __name__ == "__main__":
    simulate_powershell_script()