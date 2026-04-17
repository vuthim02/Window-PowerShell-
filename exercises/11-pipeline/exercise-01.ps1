# Exercise 01: Pipeline Basics
# Module 11: The Pipeline

Write-Host "=== Exercise 1: Pipeline Basics ===" -ForegroundColor Cyan

# Pipeline chaining
Get-Process | Select-Object -First 5 | Format-Table Name, Id, CPU

# Where-Object
Get-Service | Where-Object Status -eq 'Running' | Select-Object -First 5

# ForEach-Object
1..3 | ForEach-Object { $_ * 2 }

# Sort-Object
4, 1, 3, 2 | Sort-Object

Write-Host "`nExercise complete!" -ForegroundColor Green