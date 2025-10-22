# PowerShell脚本：生成一个随机命名的.ps1文件，其中包含获取当前用户信息的代码

# 生成随机文件名
$randomFileName = "user_info_" + (Get-Random -Maximum 10000) + ".ps1"

# 用户信息获取脚本内容
$userInfoScript = @'
# 获取当前用户信息
Write-Output "当前用户信息："

# 获取当前用户
$currentPrincipal = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Output "当前用户: $($currentPrincipal.Name)"

# 获取当前用户名（环境变量方式）
Write-Output "用户名: $env:USERNAME"
Write-Output "用户域: $env:USERDOMAIN"

# 获取计算机信息
$computerInfo = Get-ComputerInfo | Select-Object CsUserName, CsDomain, WindowsProductName, WindowsVersion
Write-Output "计算机用户: $($computerInfo.CsUserName)"
Write-Output "计算机域: $($computerInfo.CsDomain)"
Write-Output "操作系统: $($computerInfo.WindowsProductName)"
Write-Output "系统版本: $($computerInfo.WindowsVersion)"

# 获取当前登录会话信息
$currentUserSession = (Get-WmiObject -Class Win32_ComputerSystem).UserName
Write-Output "当前会话用户: $currentUserSession"
'@

# 将脚本内容写入随机命名的文件
$userInfoScript | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "已生成随机命名的PowerShell脚本: $randomFileName"
Write-Output "脚本内容："
Get-Content $randomFileName