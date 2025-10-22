# PowerShell脚本：获取当前用户信息

# 获取当前用户信息
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain
Write-Output "系统信息："
Write-Output $currentUserInfo

# 或者使用另一种方式获取当前用户
Write-Output "`n当前登录用户："
$currentPrincipal = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Output "用户名: $($currentPrincipal.Name)"
Write-Output "用户类型: $($currentPrincipal.UserType)"
Write-Output "认证类型: $($currentPrincipal.AuthenticationType)"

# 获取当前用户环境变量中的用户名
Write-Output "`n环境变量中的用户名："
Write-Output "USERNAME: $env:USERNAME"
Write-Output "USERDOMAIN: $env:USERDOMAIN"
Write-Output "COMPUTERNAME: $env:COMPUTERNAME"