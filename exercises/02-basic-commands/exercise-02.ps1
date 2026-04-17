# Exercise 02: Working with Aliases
# Module 2: Basic Commands and Cmdlets

Write-Host "=== Exercise 2: Aliases ===" -ForegroundColor Cyan

# Task 1: List all aliases
Write-Host "`nAll aliases:" -ForegroundColor Yellow
Get-Alias | Select-Object -First 10

# Task 2: Find aliases for common commands
Write-Host "`nAliases for Get-ChildItem:" -ForegroundColor Yellow
Get-Alias -Definition Get-ChildItem

Write-Host "`nAliases for Set-Location:" -ForegroundColor Yellow
Get-Alias -Definition Set-Location

# Task 3: Create a custom alias
Write-Host "`nTask 3: Create custom alias" -ForegroundColor Yellow
New-Alias -Name gpall -Value Get-Process
Write-Host "Created alias: gpall -> Get-Process"

# Task 4: Use common aliases
Write-Host "`nTask 4: Using common aliases" -ForegroundColor Yellow
# dir, ls, gci -> Get-ChildItem
# cd -> Set-Location
# pwd -> Get-Location
# cat -> Get-Content
Write-Host "dir: $( (Get-Alias dir).Definition )"
Write-Host "cd: $( (Get-Alias cd).Definition )"
Write-Host "pwd: $( (Get-Alias pwd).Definition )"

Write-Host "`nExercise complete!" -ForegroundColor Green