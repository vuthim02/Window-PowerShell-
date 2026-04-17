# Solution: Pipeline
Write-Host "=== Solution: Pipeline ===" -ForegroundColor Green
Get-Process | Select-Object -First 5 | Format-Table Name, Id, CPU
Get-Service | Where-Object Status -eq 'Running' | Select-Object -First 5
1..3 | ForEach-Object { $_ * 2 }
4, 1, 3, 2 | Sort-Object
Write-Host "`nSolution complete!" -ForegroundColor Green