# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME' AND Domain='$env:USERDOMAIN'").SID
    HomeDirectory = $env:USERPROFILE
    FullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME' AND Domain='$env:USERDOMAIN'").FullName
}

# Convert user info to string
$userInfoString = @"
# Current User Information
UserName: $($currentUserInfo.UserName)
UserDomain: $($currentUserInfo.UserDomain)
ComputerName: $($currentUserInfo.ComputerName)
UserSID: $($currentUserInfo.UserSID)
HomeDirectory: $($currentUserInfo.HomeDirectory)
FullName: $($currentUserInfo.FullName)
"@

# Generate a random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# Save the user information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "Current user information has been saved to $randomFileName"
Write-Output $userInfoString