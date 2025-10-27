import os
import random
import string

def generate_random_filename(extension=".ps1"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def create_powershell_user_info_script():
    """创建获取当前用户信息的PowerShell脚本"""
    powershell_content = """# PowerShell脚本：获取当前用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $env:USERNAME"
Write-Host "用户域: $env:USERDOMAIN"
Write-Host "用户全名: $env:USERFULLNAME"
Write-Host "用户配置文件路径: $env:USERPROFILE"
Write-Host "计算机名: $env:COMPUTERNAME"
Write-Host "操作系统: $([System.Environment]::OSVersion)"
Write-Host "当前时间: $(Get-Date)"

# 获取当前用户详细信息
$current_user = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Host "当前用户SID: $($current_user.User.Value)"
Write-Host "当前用户身份验证类型: $($current_user.AuthenticationType)"

# 显示当前用户所属的组
Write-Host "当前用户所属组:"
foreach ($group in $current_user.Groups) {
    try {
        $group_name = $group.Translate([System.Security.Principal.NTAccount]).Value
        Write-Host "  - $group_name"
    } catch {
        Write-Host "  - $($group.Value) (无法解析)"
    }
}
"""

    # 生成随机文件名
    random_filename = generate_random_filename(".ps1")
    
    # 保存PowerShell脚本
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(powershell_content)
    
    print(f"PowerShell脚本已创建：{random_filename}")
    return random_filename

if __name__ == "__main__":
    create_powershell_user_info_script()