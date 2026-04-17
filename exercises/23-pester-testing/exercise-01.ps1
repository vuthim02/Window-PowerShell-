# Exercise 01: Pester Basics
# Module 23: Testing with Pester

Write-Host "=== Exercise 1: Pester ===" -ForegroundColor Cyan

# Check if Pester is available
if (Get-Module -ListAvailable Pester) {
    Import-Module Pester -MinimumVersion 5.0 -ErrorAction SilentlyContinue
    Get-Module Pester | Select-Object Version
} else {
    Write-Host "Pester module not installed. Install with: Install-Module -Name Pester -Force"
}

Write-Host "`nExercise complete!" -ForegroundColor Green