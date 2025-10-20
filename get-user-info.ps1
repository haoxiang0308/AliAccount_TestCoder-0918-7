# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    UserProfile = $env:USERPROFILE
    CurrentDateTime = Get-Date
}

# 显示当前用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
Write-Host "用户名: $($currentUserInfo.UserName)"
Write-Host "用户域: $($currentUserInfo.UserDomain)"
Write-Host "计算机名: $($currentUserInfo.ComputerName)"
Write-Host "用户SID: $($currentUserInfo.UserSID)"
Write-Host "用户配置文件路径: $($currentUserInfo.UserProfile)"
Write-Host "当前时间: $($currentUserInfo.CurrentDateTime)"

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000) + ".ps1"

# 将用户信息保存到随机命名的.ps1文件中
$scriptContent = @"
# 保存的用户信息 - 生成时间: $($currentUserInfo.CurrentDateTime)

`$savedUserInfo = @{
    UserName = '$($currentUserInfo.UserName)'
    UserDomain = '$($currentUserInfo.UserDomain)'
    ComputerName = '$($currentUserInfo.ComputerName)'
    UserSID = '$($currentUserInfo.UserSID)'
    UserProfile = '$($currentUserInfo.UserProfile)'
    SavedDateTime = '$($currentUserInfo.CurrentDateTime)'
}

Write-Host "已保存的用户信息：" -ForegroundColor Green
Write-Host "用户名: `$savedUserInfo.UserName"
Write-Host "用户域: `$savedUserInfo.UserDomain"
Write-Host "计算机名: `$savedUserInfo.ComputerName"
Write-Host "用户SID: `$savedUserInfo.UserSID"
Write-Host "用户配置文件路径: `$savedUserInfo.UserProfile"
Write-Host "保存时间: `$savedUserInfo.SavedDateTime"
"@

# 保存到文件
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName" -ForegroundColor Yellow