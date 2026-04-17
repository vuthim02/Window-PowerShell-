# Exercise 01: Azure Module
# Module 27: Azure PowerShell

Write-Host "=== Exercise 1: Azure ===" -ForegroundColor Cyan

# Check if Az module is available
if (Get-Module -ListAvailable Az.*) {
    Get-Module -ListAvailable Az.* | Select-Object Name, Version
} else {
    Write-Host "Azure modules not installed"
    Write-Host "Install with: Install-Module -Name Az -AllowClobber"
}

Write-Host "`nExercise complete!" -ForegroundColor Green