# Exercise 03: DSC Resource
# Module 20: DSC

Write-Host "=== Exercise 3: DSC Resources ===" -ForegroundColor Cyan

# Get available resources
Get-DscResource | Where-Object { $_.ModuleName -like '*PSDesiredStateConfiguration*' } | Select-Object -First 10

Write-Host "`nExercise complete!" -ForegroundColor Green