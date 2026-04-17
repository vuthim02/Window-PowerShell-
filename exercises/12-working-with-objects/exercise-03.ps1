# Exercise 03: Select-Object
# Module 12: Working with Objects

Write-Host "=== Exercise 3: Select ===" -ForegroundColor Cyan

# Select properties
Get-Process | Select-Object Name, Id, CPU | Select-Object -First 5

# Select with calculated properties
Get-Process | Select-Object Name, @{N='MB';E={[math]::Round($_.WorkingSet64/1MB,2)}} | Select-Object -First 5

# Select-Object with -ExpandProperty
$services = Get-Service | Select-Object -First 3
$services | Select-Object -ExpandProperty Status

Write-Host "`nExercise complete!" -ForegroundColor Green