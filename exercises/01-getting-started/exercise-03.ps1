# Exercise 03: Your First Script
# Module 1: Getting Started with PowerShell

Write-Host "=== Exercise 3: System Info Script ===" -ForegroundColor Cyan

# Task: Create a script that displays:
# 1. PowerShell version
# 2. Current execution policy
# 3. Number of running processes
# 4. Number of running services
# 5. Current date and time

# Display PowerShell Version
Write-Host "`nPowerShell Version:" -ForegroundColor Yellow
$PSVersionTable.PSVersion

# Display Execution Policy
Write-Host "`nExecution Policy:" -ForegroundColor Yellow
Get-ExecutionPolicy

# Display Process Count
Write-Host "`nRunning Processes:" -ForegroundColor Yellow
(Get-Process).Count

# Display Service Count
Write-Host "`nRunning Services:" -ForegroundColor Yellow
(Get-Service).Count

# Display Current Date/Time
Write-Host "`nCurrent Date/Time:" -ForegroundColor Yellow
Get-Date

Write-Host "`nExercise complete!" -ForegroundColor Green