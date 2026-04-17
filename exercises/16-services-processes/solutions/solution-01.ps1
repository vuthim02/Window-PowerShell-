# Solution: Services
Write-Host "=== Solution: Services ===" -ForegroundColor Green
Get-Service | Select-Object -First 10 | Format-Table Status, Name, DisplayName -AutoSize
Write-Host "Running: $((Get-Service | Where-Object Status -eq 'Running').Count)"
Write-Host "`nSolution complete!" -ForegroundColor Green