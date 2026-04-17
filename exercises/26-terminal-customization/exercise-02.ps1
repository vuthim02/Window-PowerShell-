# Exercise 02: Profile Customization
# Module 26: Terminal Customization

Write-Host "=== Exercise 2: Profile ===" -ForegroundColor Cyan

# Check profile location
$PROFILE
Test-Path $PROFILE

# Profile variables
Write-Host "All Users All Hosts: $($NSSM = [Environment]::ExpandEnvironmentVariables('%PROFILE%')); $NSSM"
Write-Host "Current User: $HOME\Documents\PowerShell\Microsoft.PowerShell_profile.ps1"

Write-Host "`nExercise complete!" -ForegroundColor Green