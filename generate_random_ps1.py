import os
import random
import datetime

# 模拟PowerShell的用户信息获取功能
def get_user_info():
    """模拟获取当前用户信息"""
    user_info = {
        'UserName': os.getenv('USER', 'unknown'),
        'UserDomain': os.getenv('HOSTNAME', 'unknown'),
        'ComputerName': os.getenv('HOSTNAME', 'unknown'),
        'UserProfile': os.getenv('HOME', '/home'),
        'CurrentDateTime': datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    }
    return user_info

def generate_random_ps1_file():
    """生成随机命名的.ps1文件，包含用户信息"""
    user_info = get_user_info()
    
    # 生成随机文件名
    timestamp = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
    random_num = random.randint(1000, 9999)
    random_filename = f"UserInfo_{timestamp}_{random_num}.ps1"
    
    # 直接构建PowerShell脚本内容
    ps1_content = f"""# 保存的用户信息 - 生成时间: {user_info['CurrentDateTime']}

`$savedUserInfo = @{{\n    UserName = '{user_info['UserName']}'\n    UserDomain = '{user_info['UserDomain']}'\n    ComputerName = '{user_info['ComputerName']}'\n    UserProfile = '{user_info['UserProfile']}'\n    SavedDateTime = '{user_info['CurrentDateTime']}'\n}}

Write-Host "已保存的用户信息：" -ForegroundColor Green
Write-Host "用户名: `$savedUserInfo.UserName"
Write-Host "用户域: `$savedUserInfo.UserDomain"
Write-Host "计算机名: `$savedUserInfo.ComputerName"
Write-Host "用户配置文件路径: `$savedUserInfo.UserProfile"
Write-Host "保存时间: `$savedUserInfo.SavedDateTime"
"""
    
    # 写入文件
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(ps1_content)
    
    print(f"PowerShell脚本已生成: {random_filename}")
    print(f"内容:\n{ps1_content}")
    
    return random_filename

if __name__ == "__main__":
    generate_random_ps1_file()