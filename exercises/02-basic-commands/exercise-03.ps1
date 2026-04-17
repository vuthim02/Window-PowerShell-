# Exercise 03: Parameters and Formatting
# Module 2: Basic Commands and Cmdlets

Write-Host "=== Exercise 3: Parameters and Formatting ===" -ForegroundColor Cyan

# Task 1: Using parameters
Write-Host "`nTask 1: Get-Process with Name parameter" -ForegroundColor Yellow
Get-Process -Name PowerShell* | Format-Table Id, ProcessName, WorkingSet64 -AutoSize

# Task 2: Using -Filter parameter
Write-Host "`nTask 2: Get-Service with Status parameter" -ForegroundColor Yellow
Get-Service | Where-Object Status -eq 'Running' | Select-Object -First 5

# Task 3: Format table output
Write-Host "`nTask 3: Format-Table" -ForegroundColor Yellow
Get-Process | Select-Object -First 5 | Format-Table Id, ProcessName, CPU, WorkingSet64 -AutoSize

# Task 4: Format list output
Write-Host "`nTask 4: Format-List" -ForegroundColor Yellow
Get-Process | Select-Object -First 1 | Format-List *

Write-Host "`nExercise complete!" -ForegroundColor Green