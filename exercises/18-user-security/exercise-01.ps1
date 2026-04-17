# Exercise 01: User Management
# Module 18: User Management and Security

Write-Host "=== Exercise 1: User Management ===" -ForegroundColor Cyan

# Current user
[System.Security.Principal.WindowsIdentity]::GetCurrent() | Select-Object Name, AuthenticationType

# Check admin
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
Write-Host "Is Admin: $isAdmin"

Write-Host "`nExercise complete!" -ForegroundColor Green