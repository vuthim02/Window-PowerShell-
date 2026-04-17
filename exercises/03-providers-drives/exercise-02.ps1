# Exercise 02: Variables and Data Types
# Module 3: Working with Variables

Write-Host "=== Exercise 2: Variables ===" -ForegroundColor Cyan

# Task 1: Create variables
Write-Host "`nTask 1: Creating Variables" -ForegroundColor Yellow
$name = "PowerShell"
$version = 7.0
$isAwesome = $true

Write-Host "Name: $name"
Write-Host "Version: $version"
Write-Host "Is Awesome: $isAwesome"

# Task 2: Variable types
Write-Host "`nTask 2: Variable Types" -ForegroundColor Yellow
$myString = "Hello"
$myInt = 42
$myDouble = 3.14
$myBool = $false

Write-Host "String: $($myString.GetType().Name)"
Write-Host "Int: $($myInt.GetType().Name)"
Write-Host "Double: $($myDouble.GetType().Name)"
Write-Host "Bool: $($myBool.GetType().Name)"

# Task 3: String operations
Write-Host "`nTask 3: String Operations" -ForegroundColor Yellow
$text = "  PowerShell  "
Write-Host "Original: '$text'"
Write-Host "Trimmed: '$($text.Trim())'"
Write-Host "Upper: $($text.ToUpper())"
Write-Host "Lower: $($text.ToLower())"

Write-Host "`nExercise complete!" -ForegroundColor Green