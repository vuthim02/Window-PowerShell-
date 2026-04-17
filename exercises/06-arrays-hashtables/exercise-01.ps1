# Exercise 01: Arrays
# Module 6: Arrays and Hashtables

Write-Host "=== Exercise 1: Arrays ===" -ForegroundColor Cyan

# Creating arrays
$fruits = @("apple", "banana", "cherry")
$numbers = 1..5
$empty = @()

Write-Host "Fruits: $fruits"
Write-Host "Numbers: $numbers"
Write-Host "Count: $($fruits.Count)"

# Array indexing
Write-Host "First: $($fruits[0])"
Write-Host "Last: $($fruits[-1])"

# Array operations
$fruits += "orange"
Write-Host "Added: $($fruits[-1])"

Write-Host "`nExercise complete!" -ForegroundColor Green