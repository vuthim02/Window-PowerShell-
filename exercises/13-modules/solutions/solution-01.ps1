# Solution: Modules
Write-Host "=== Solution: Modules ===" -ForegroundColor Green
Get-Module | Select-Object Name, Version | Select-Object -First 5
Get-Module -ListAvailable | Select-Object Name | Select-Object -First 10
Import-Module Microsoft.PowerShell.Management -Force
Get-Command -Module Microsoft.PowerShell.Management | Select-Object -First 10
Write-Host "`nSolution complete!" -ForegroundColor Green