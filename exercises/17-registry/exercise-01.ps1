# Exercise 01: Registry Basics
# Module 17: Registry

Write-Host "=== Exercise 1: Registry ===" -ForegroundColor Cyan

# Navigate to registry
Set-Location HKCU:
Get-ChildItem | Select-Object -First 5

# Registry paths
# Get-ItemProperty HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion

Set-Location C:

Write-Host "`nExercise complete!" -ForegroundColor Green