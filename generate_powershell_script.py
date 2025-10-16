import os
import random
import string

def generate_random_filename(extension=".ps1"):
    """生成随机文件名"""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def create_powershell_user_info_script():
    """创建获取当前用户信息的PowerShell脚本内容"""
    powershell_script = '''# 获取当前用户信息
Write-Host "当前用户信息："

# 获取当前用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取用户域（如果适用）
$userdomain = $env:USERDOMAIN
Write-Host "用户域: $userdomain"

# 获取用户全名（如果在AD中配置）
$fullname = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
if ($fullname) {
    Write-Host "全名: $fullname"
} else {
    Write-Host "全名: 未设置"
}

# 获取用户主目录
$userprofile = $env:USERPROFILE
Write-Host "用户主目录: $userprofile"

# 获取计算机名
$computername = $env:COMPUTERNAME
Write-Host "计算机名: $computername"

# 获取用户SID
try {
    $currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $userSid = $currentUser.User.Value
    Write-Host "用户SID: $userSid"
} catch {
    Write-Host "无法获取用户SID"
}

# 获取用户组成员身份
try {
    $groups = (Get-WmiObject -Class Win32_GroupUser | Where-Object { $_.PartComponent -like "*$username*" } | ForEach-Object {
        $group = $_.GroupComponent -split '='
        $groupName = $group[1].Trim('"')
        $groupName
    }) -join ', '
    Write-Host "所属组: $groups"
} catch {
    Write-Host "无法获取用户组信息"
}
'''
    return powershell_script

def main():
    # 生成PowerShell脚本内容
    ps_script_content = create_powershell_user_info_script()
    
    # 生成随机文件名
    random_filename = generate_random_filename(".ps1")
    filepath = os.path.join("/workspace", random_filename)
    
    # 将脚本内容写入文件
    with open(filepath, 'w', encoding='utf-8') as file:
        file.write(ps_script_content)
    
    print(f"PowerShell脚本已创建: {filepath}")

if __name__ == "__main__":
    main()