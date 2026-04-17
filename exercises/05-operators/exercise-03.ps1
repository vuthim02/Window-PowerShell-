# Exercise 03: Arithmetic Operators
# Module 5: Operators and Expressions

Write-Host "=== Exercise 3: Arithmetic ===" -ForegroundColor Cyan

# Basic math
Write-Host "Add: $(5 + 3)"
Write-Host "Subtract: $(5 - 3)"
Write-Host "Multiply: $(5 * 3)"
Write-Host "Divide: $(15 / 3)"
Write-Host "Modulus: $(17 % 5)"

# Increment/Decrement
$counter = 5
$counter++
Write-Host "Increment: $counter"
$counter--
Write-Host "Decrement: $counter"

# Assignment operators
$value = 10
$value += 5
Write-Host "+=: $value"
$value -= 3
Write-Host "-=: $value"

Write-Host "`nExercise complete!" -ForegroundColor Green