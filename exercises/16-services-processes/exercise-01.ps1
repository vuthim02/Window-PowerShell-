# Exercise 01: Services
# Module 16: Services and Processes

Write-Host "=== Exercise 1: Services ===" -ForegroundColor Cyan

# Get all services
Get-Service | Select-Object -First 10 | Format-Table Status, Name, DisplayName -AutoSize

# Running services
Get-Service | Where-Object Status -eq 'Running' | Measure-Object | Select-Object -ExpandProperty Count

# Stop/Start service (requires admin for system services)
# Get-Service -Name wuauserv | Stop-Service -WhatIf

Write-Host "`nExercise complete!" -ForegroundColor Green