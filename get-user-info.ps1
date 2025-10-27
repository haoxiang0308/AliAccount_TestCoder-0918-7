# PowerShell script to get current user information and save to a randomly named ps1 file

# Get current user information
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain
$userEnvInfo = Get-ItemProperty "HKLM:SOFTWARE\Microsoft\Windows NT\CurrentVersion\" | Select-Object RegisteredOwner, RegisteredOrganization

# Alternative method to get user info using environment variables
$userName = $env:USERNAME
$userDomain = $env:USERDOMAIN
$computerName = $env:COMPUTERNAME
$userProfile = $env:USERPROFILE

# Create a hashtable with user information
$userData = @{
    UserName = $userName
    UserDomain = $userDomain
    ComputerName = $computerName
    UserProfile = $userProfile
    DateTime = Get-Date
}

# Convert the user data to a string representation
$infoString = @"
# Current User Information
# Generated on: $($userData.DateTime)

Current User: $($userData.UserName)
User Domain: $($userData.UserDomain)
Computer Name: $($userData.ComputerName)
User Profile Path: $($userData.UserProfile)
"@

# Generate a random filename with .ps1 extension
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# Save the information to the randomly named file
$infoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information saved to: $randomFileName"
Write-Host $infoString