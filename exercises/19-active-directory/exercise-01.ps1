# Exercise 01: AD Basics
# Module 19: Active Directory Administration

Write-Host "=== Exercise 1: AD Basics ===" -ForegroundColor Cyan

Write-Host "Note: Requires RSAT tools and AD module" -ForegroundColor Yellow

# Check if AD module available
if (Get-Module -ListAvailable -Name ActiveDirectory) {
    Import-Module ActiveDirectory
    # Get-ADDomain
    # Get-ADUser -Filter *
} else {
    Write-Host "AD module not available - install RSAT"
}

Write-Host "`nExercise complete!" -ForegroundColor Green