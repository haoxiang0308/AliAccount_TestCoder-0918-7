# PowerShell脚本：获取当前用户信息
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
