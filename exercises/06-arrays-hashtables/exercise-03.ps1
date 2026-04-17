# Exercise 03: Array Methods
# Module 6: Arrays and Hashtables

Write-Host "=== Exercise 3: Array Methods ===" -ForegroundColor Cyan

$numbers = @(1, 2, 3, 4, 5)

# Where
$filtered = $numbers | Where-Object { $_ -gt 2 }
Write-Host "Where > 2: $filtered"

# ForEach
$squared = $numbers | ForEach-Object { $_ * 2 }
Write-Host "Squared: $squared"

# Sort
$unsorted = @(5, 2, 8, 1)
$sorted = $unsorted | Sort-Object
Write-Host "Sorted: $sorted"

# Unique
$withDupes = @(1, 2, 2, 3, 3, 3)
$unique = $withDupes | Select-Object -Unique
Write-Host "Unique: $unique"

Write-Host "`nExercise complete!" -ForegroundColor Green