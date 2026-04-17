# Exercise 02: Debugging
# Module 9: Error Handling and Debugging

Write-Host "=== Exercise 2: Debugging ===" -ForegroundColor Cyan

# Using Write-Debug
$DebugPreference = "Continue"
Write-Debug "Debug message"

# Using Write-Verbose
Write-Verbose "Verbose message"

# Using Write-Warning
Write-Warning "Warning message"

# Using Write-Error
Write-Error "Error message"

# Get-Help for debugging
Get-Help about_Debugging

Write-Host "`nExercise complete!" -ForegroundColor Green