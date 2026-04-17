# Exercise 03: Custom Drives
# Module 3: Providers and Drives

Write-Host "=== Exercise 3: Custom Drives ===" -ForegroundColor Cyan

# Task 1: Create a custom PSDrive
Write-Host "`nTask 1: Create Custom PSDrive" -ForegroundColor Yellow
New-PSDrive -Name MyDocs -PSProvider FileSystem -Root $HOME\Documents

# Task 2: Use the custom drive
Write-Host "`nTask 2: Navigate Custom Drive" -ForegroundColor Yellow
Set-Location MyDocs:
Get-Location
Set-Location C:

# Task 3: Remove the custom drive
Write-Host "`nTask 3: Remove Custom PSDrive" -ForegroundColor Yellow
Remove-PSDrive -Name MyDocs

Write-Host "`nExercise complete!" -ForegroundColor Green