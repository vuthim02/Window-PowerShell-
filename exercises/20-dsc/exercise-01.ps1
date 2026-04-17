# Exercise 01: DSC Basics
# Module 20: Desired State Configuration

Write-Host "=== Exercise 1: DSC Basics ===" -ForegroundColor Cyan

# DSC resources
Get-DscResource | Select-Object -First 10

Write-Host "`nNote: DSC requires PowerShell 5.1+ and proper configuration" -ForegroundColor Yellow

Write-Host "`nExercise complete!" -ForegroundColor Green