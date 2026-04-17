# Exercise 02: Working with Numbers
# Module 4: Variables and Data Types

Write-Host "=== Exercise 2: Numbers ===" -ForegroundColor Cyan

# Math operations
$a = 10
$b = 3

Write-Host "Add: $($a + $b)"
Write-Host "Subtract: $($a - $b)"
Write-Host "Multiply: $($a * $b)"
Write-Host "Divide: $($a / $b)"
Write-Host "Modulus: $($a % $b)"

# Math functions
[math]::Round(3.567, 2)
[math]::Floor(3.9)
[math]::Ceiling(3.1)
[math]::Sqrt(16)

Write-Host "`nExercise complete!" -ForegroundColor Green