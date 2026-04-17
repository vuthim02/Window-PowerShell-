# Exercise 01: Working with Providers and Drives
# Module 3: Providers and Drives

Write-Host "=== Exercise 1: Providers and Drives ===" -ForegroundColor Cyan

# Task 1: List all providers
Write-Host "`nTask 1: List all PSProviders" -ForegroundColor Yellow
Get-PSProvider | Format-Table Name, Capabilities -AutoSize

# Task 2: List all PSDrive
Write-Host "`nTask 2: List all PSDrives" -ForegroundColor Yellow
Get-PSDrive | Format-Table Name, Used, Free, Provider -AutoSize

# Task 3: Navigate registry
Write-Host "`nTask 3: Registry Navigation (HKCU:)" -ForegroundColor Yellow
Set-Location HKCU:
Get-ChildItem | Select-Object -First 5
Set-Location C:

# Task 4: Navigate environment
Write-Host "`nTask 4: Environment Variables" -ForegroundColor Yellow
Set-Location Env:
Get-ChildItem | Select-Object -First 5
Set-Location C:

Write-Host "`nExercise complete!" -ForegroundColor Green