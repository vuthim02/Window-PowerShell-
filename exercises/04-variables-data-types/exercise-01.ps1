# Exercise 01: Variables and Data Types
# Module 4: Variables and Data Types

Write-Host "=== Exercise 1: Variables ===" -ForegroundColor Cyan

# Task 1: Create variables of different types
$name = "John"
$age = 30
$price = 19.99
$isActive = $true

Write-Host "Name: $name ($($name.GetType().Name))"
Write-Host "Age: $age ($($age.GetType().Name))"
Write-Host "Price: $price ($($price.GetType().Name))"
Write-Host "Active: $isActive ($($isActive.GetType().Name))"

# Task 2: Type casting
$intString = "42"
$castInt = [int]$intString
Write-Host "Cast: $($castInt.GetType().Name) - $castInt"

# Task 3: String methods
$text = "PowerShell"
Write-Host "Substring: $($text.Substring(0,5))"
Write-Host "Replace: $($text.Replace('Power','Super'))"

Write-Host "`nExercise complete!" -ForegroundColor Green