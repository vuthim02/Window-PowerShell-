# Exercise 02: Registry Operations
# Module 17: Registry

Write-Host "=== Exercise 2: Registry Operations ===" -ForegroundColor Cyan

# Read registry value
# Get-ItemProperty -Path "HKCU:\Environment" -Name PATH

# Create registry key (requires admin)
# New-Item -Path "HKCU:\Software\MyApp"

# Set registry value
# Set-ItemProperty -Path "HKCU:\Software\MyApp" -Name "Version" -Value "1.0"

Write-Host "`nNote: Registry operations require appropriate permissions" -ForegroundColor Yellow

Write-Host "`nExercise complete!" -ForegroundColor Green