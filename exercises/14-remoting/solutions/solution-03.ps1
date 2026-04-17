# Solution: PSSessions
Write-Host "=== Solution: PSSessions ===" -ForegroundColor Green
Get-PSSession | Select-Object Name, State, ComputerName
Write-Host "`nNote: Use New-PSSession for remote connections" -ForegroundColor Yellow
Write-Host "Solution complete!" -ForegroundColor Green