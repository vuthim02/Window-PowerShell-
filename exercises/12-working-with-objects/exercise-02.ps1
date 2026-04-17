# Exercise 02: Object Methods
# Module 12: Working with Objects

Write-Host "=== Exercise 2: Methods ===" -ForegroundColor Cyan

# Using object methods
$str = "PowerShell"
Write-Host "Upper: $($str.ToUpper())"
Write-Host "Length: $($str.Length)"

# DateTime methods
$now = Get-Date
Write-Host "AddDays: $($now.AddDays(7))"

# Methods on collection
$numbers = 1..5
Write-Host "Count: $($numbers.Count)"
Write-Host "Sum: $($numbers | Measure-Object -Sum).Sum"

Write-Host "`nExercise complete!" -ForegroundColor Green