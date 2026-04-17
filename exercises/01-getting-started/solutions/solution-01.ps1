# Solution: Exercise 1 - PowerShell Environment Check
# Module 1: Getting Started with PowerShell

Write-Host "=== Solution 1: PowerShell Environment Check ===" -ForegroundColor Green

# Display version table
$PSVersionTable

# Display version number
Write-Host "`nVersion: $($PSVersionTable.PSVersion)" -ForegroundColor Cyan

# Display edition
Write-Host "Edition: $($PSVersionTable.PSEdition)" -ForegroundColor Cyan

# Check PowerShell 7+
if ($PSVersionTable.PSVersion.Major -ge 7) {
    Write-Host "Running PowerShell 7 or later!" -ForegroundColor Green
} else {
    Write-Host "Running Windows PowerShell 5.1" -ForegroundColor Yellow
}

# Execution policy
Write-Host "`nExecution Policy: $(Get-ExecutionPolicy)" -ForegroundColor Cyan

# All scopes
Write-Host "`nAll Execution Policy Scopes:" -ForegroundColor Cyan
Get-ExecutionPolicy -List

Write-Host "`nSolution complete!" -ForegroundColor Green