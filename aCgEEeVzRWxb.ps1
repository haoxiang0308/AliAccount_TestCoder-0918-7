# PowerShell script to get current user information
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "Username: $($currentUser.Name)"
Write-Host "User Type: $($currentUser.User)"
Write-Host "Is Admin: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# Alternative method using environment variables
Write-Host "`nAlternative method using environment variables:" -ForegroundColor Green
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"

# Export user info to a text file as well
$userInfo = @{
    Username = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    IsAdmin = $userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)
} | Out-String

Write-Output $userInfo
