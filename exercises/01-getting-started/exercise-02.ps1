# Exercise 02: Exploring Commands
# Module 1: Getting Started with PowerShell

Write-Host "=== Exercise 2: Exploring Commands ===" -ForegroundColor Cyan

# Task 1: Find all commands
Write-Host "`nTotal commands available:" -ForegroundColor Yellow
(Get-Command).Count

# Task 2: Find all commands that start with "Get-"
Write-Host "`nCommands starting with 'Get-':" -ForegroundColor Yellow
Get-Command -Verb Get | Measure-Object | Select-Object -ExpandProperty Count

# Task 3: List all commands related to services
Write-Host "`nService-related commands:" -ForegroundColor Yellow
Get-Command -Noun Service | Select-Object -First 10

# Task 4: Find commands in a specific module
Write-Host "`nCommands in Microsoft.PowerShell.Management:" -ForegroundColor Yellow
Get-Command -Module Microsoft.PowerShell.Management | Measure-Object | Select-Object -ExpandProperty Count

# Task 5: Get help for a new command
Write-Host "`n=== Getting Help ===" -ForegroundColor Cyan
Get-Help Get-ChildItem -Online

Write-Host "`nExercise complete!" -ForegroundColor Green