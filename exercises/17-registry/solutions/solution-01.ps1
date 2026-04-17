# Solution: Registry
Write-Host "=== Solution: Registry ===" -ForegroundColor Green
Set-Location HKCU:
Get-ChildItem | Select-Object -First 5
Set-Location C:
Write-Host "`nSolution complete!" -ForegroundColor Green