# 获取当前用户信息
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
