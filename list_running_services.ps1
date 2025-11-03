# PowerShell script to list running services and save to a file with random name

# Generate a random filename
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"

# Get running services and export to the random filename
Get-Service | Where-Object {$_.Status -eq "Running"} | Out-File -FilePath $randomFileName

Write-Host "Running services have been saved to: $randomFileName"