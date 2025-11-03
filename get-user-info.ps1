# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    UserProfile = $env:USERPROFILE
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    FullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
}

# Convert user info to string representation
$userInfoString = @"
# Current User Information
UserName: $($currentUserInfo.UserName)
UserDomain: $($currentUserInfo.UserDomain)
ComputerName: $($currentUserInfo.ComputerName)
UserSID: $($currentUserInfo.UserSID)
UserProfile: $($currentUserInfo.UserProfile)
HomeDirectory: $($currentUserInfo.HomeDirectory)
FullName: $($currentUserInfo.FullName)
"@

# Generate a random filename with .ps1 extension
$randomFileName = "user_info_" + (Get-Random -Maximum 10000) + ".ps1"
$fullPath = Join-Path $PSScriptRoot $randomFileName

# Write the user information to the randomly named file
$userInfoString | Out-File -FilePath $fullPath -Encoding UTF8

Write-Host "Current user information has been saved to: $fullPath"
Write-Host "File contents:"
Get-Content $fullPath