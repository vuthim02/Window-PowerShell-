# Solution: Azure
Write-Host "=== Solution: Azure ===" -ForegroundColor Green
if (Get-Module -ListAvailable Az.*) {
    Get-Module -ListAvailable Az.* | Select-Object Name, Version
} else { Write-Host "Install: Install-Module Az -AllowClobber" }
Write-Host "`nSolution complete!" -ForegroundColor Green