# Exercise 03: Process Properties
# Module 16: Services and Processes

Write-Host "=== Exercise 3: Process Properties ===" -ForegroundColor Cyan

# Get process with properties
$proc = Get-Process -Id $PID
$proc.StartTime
$proc.Threads.Count
$proc.HandleCount
$proc.WorkingSet64

# Module information
$proc.Modules | Select-Object -First 5

Write-Host "`nExercise complete!" -ForegroundColor Green