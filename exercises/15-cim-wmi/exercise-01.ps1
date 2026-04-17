# Exercise 01: CIM and WMI
# Module 15: CIM and WMI

Write-Host "=== Exercise 1: CIM Classes ===" -ForegroundColor Cyan

# List CIM classes
Get-CimClass -Namespace root/cimv2 | Where-Object { $_.CimClassName -like 'Win32_*' } | Select-Object -First 10

# Get system info
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, Architecture

Write-Host "`nExercise complete!" -ForegroundColor Green