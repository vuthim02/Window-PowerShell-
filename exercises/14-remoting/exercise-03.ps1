# Exercise 03: PSSessions
# Module 14: Remote Management

Write-Host "=== Exercise 3: PSSessions ===" -ForegroundColor Cyan

# List sessions
Get-PSSession | Select-Object Name, State, ComputerName

# Note: Requires remote machine setup
Write-Host "`nNote: Create session with New-PSSession -ComputerName <target>" -ForegroundColor Yellow

Write-Host "`nExercise complete!" -ForegroundColor Green