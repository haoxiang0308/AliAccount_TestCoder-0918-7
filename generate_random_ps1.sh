#!/bin/bash

# Generate a random filename for the PowerShell script
random_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 12 | head -n 1)
ps1_filename="${random_name}.ps1"

# Create the PowerShell script content
cat > "$ps1_filename" << 'EOF'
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
EOF

echo "PowerShell script created: $ps1_filename"
echo "Content of the file:"
cat "$ps1_filename"