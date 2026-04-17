# Exercise 02: Processes
# Module 16: Services and Processes

Write-Host "=== Exercise 2: Processes ===" -ForegroundColor Cyan

# Get all processes
Get-Process | Select-Object -First 10 | Format-Table Id, Name, CPU, WorkingSet64 -AutoSize

# Specific process
Get-Process -Name PowerShell*, explorer | Format-Table Id, Name, WorkingSet64 -AutoSize

# Process by ID
$pid | ForEach-Object { Get-Process -Id $_ }

Write-Host "`nExercise complete!" -ForegroundColor Green