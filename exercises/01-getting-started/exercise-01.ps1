# Exercise 01: Checking Your PowerShell Environment
# Module 1: Getting Started with PowerShell

# Task 1: Check your PowerShell version
Write-Host "=== Exercise 1: PowerShell Environment Check ===" -ForegroundColor Cyan

# TODO: Display the version table
$PSVersionTable

# TODO: Display just the version number
$PSVersionTable.PSVersion

# TODO: Display the edition (Desktop or Core)
$PSVersionTable.PSEdition

# Task 2: Determine if running PowerShell 7+
if ($PSVersionTable.PSVersion.Major -ge 7) {
    Write-Host "Running PowerShell 7 or later!" -ForegroundColor Green
} else {
    Write-Host "Running Windows PowerShell 5.1" -ForegroundColor Yellow
}

# Task 3: Check execution policy
Write-Host "`n=== Execution Policy ===" -ForegroundColor Cyan
Get-ExecutionPolicy

# Task 4: List all available scopes
Write-Host "`n=== All Execution Policy Scopes ===" -ForegroundColor Cyan
Get-ExecutionPolicy -List

Write-Host "`nExercise complete!" -ForegroundColor Green