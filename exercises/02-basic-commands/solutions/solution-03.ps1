# Solution: Parameters Exercise 3
# Module 2: Basic Commands

Write-Host "=== Solution: Parameters ===" -ForegroundColor Green

# Named parameters
Get-Process -Name PowerShell* | Format-Table -AutoSize

# Where-Object filtering
Get-Service | Where-Object Status -eq 'Running' | Select-Object -First 5

# Format output
Get-Process | Select-Object -First 5 | Format-Table Id, ProcessName, WorkingSet64 -AutoSize
Get-Process | Select-Object -First 1 | Format-List *

Write-Host "`nSolution complete!" -ForegroundColor Green