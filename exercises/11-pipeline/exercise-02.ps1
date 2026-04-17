# Exercise 02: Pipeline Variables
# Module 11: The Pipeline

Write-Host "=== Exercise 2: Pipeline Variables ===" -ForegroundColor Cyan

# $_ automatic variable
1..5 | ForEach-Object { "Number: $_" }

# $PSItem
1..3 | ForEach-Object { $PSItem * 10 }

# Multiple pipeline operations
$results = 1..10 | Where-Object { $_ % 2 -eq 0 } | ForEach-Object { $_ * 2 }
Write-Host "Results: $results"

Write-Host "`nExercise complete!" -ForegroundColor Green