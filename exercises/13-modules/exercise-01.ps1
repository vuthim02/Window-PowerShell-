# Exercise 01: Working with Modules
# Module 13: Modules and Snap-ins

Write-Host "=== Exercise 1: Modules ===" -ForegroundColor Cyan

# List loaded modules
Get-Module | Select-Object Name, Version

# List available modules
Get-Module -ListAvailable | Select-Object Name | Select-Object -First 10

# Import module
Import-Module Microsoft.PowerShell.Management

# Get module commands
Get-Command -Module Microsoft.PowerShell.Management | Select-Object -First 10

Write-Host "`nExercise complete!" -ForegroundColor Green