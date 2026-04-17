# Solution: Processes
Write-Host "=== Solution: Processes ===" -ForegroundColor Green
Get-Process | Select-Object -First 10 | Format-Table Id, Name, CPU, WorkingSet64 -AutoSize
Get-Process -Name PowerShell*, explorer | Format-Table Id, Name, WorkingSet64 -AutoSize
Write-Host "`nSolution complete!" -ForegroundColor Green