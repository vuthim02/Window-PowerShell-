# Exercise 01: Remote Sessions
# Module 14: Remote Management

Write-Host "=== Exercise 1: Remote Sessions ===" -ForegroundColor Cyan

# Test remoting availability
Test-WSMan -ComputerName localhost

# Get current session configuration
Get-PSSessionConfiguration | Select-Object Name, Permission

Write-Host "`nNote: Enable remoting with Enable-PSRemoting on target machines" -ForegroundColor Yellow

Write-Host "`nExercise complete!" -ForegroundColor Green