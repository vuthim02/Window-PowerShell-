# Solution: Exercise 2 - Exploring Commands
# Module 1: Getting Started with PowerShell

Write-Host "=== Solution 2: Exploring Commands ===" -ForegroundColor Green

Write-Host "`nTotal commands: $((Get-Command).Count)" -ForegroundColor Cyan
Write-Host "Get commands: $((Get-Command -Verb Get).Count)" -ForegroundColor Cyan
Write-Host "Service commands: $((Get-Command -Noun Service).Count)" -ForegroundColor Cyan

Write-Host "`nCommands in Microsoft.PowerShell.Management: $((Get-Command -Module Microsoft.PowerShell.Management).Count)" -ForegroundColor Cyan

Write-Host "`nSolution complete!" -ForegroundColor Green