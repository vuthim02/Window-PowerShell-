# Solution: Exercise 3 - System Info Script
# Module 1: Getting Started with PowerShell

Write-Host "=== Solution: System Info Script ===" -ForegroundColor Green

Write-Host "`nPowerShell Version: $($PSVersionTable.PSVersion)" -ForegroundColor Cyan
Write-Host "Execution Policy: $(Get-ExecutionPolicy)" -ForegroundColor Cyan
Write-Host "Running Processes: $((Get-Process).Count)" -ForegroundColor Cyan
Write-Host "Running Services: $((Get-Service).Count)" -ForegroundColor Cyan
Write-Host "Current Date/Time: $(Get-Date)" -ForegroundColor Cyan

Write-Host "`nSolution complete!" -ForegroundColor Green