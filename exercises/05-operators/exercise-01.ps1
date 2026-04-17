# Exercise 01: Operators
# Module 5: Operators and Expressions

Write-Host "=== Exercise 1: Comparison Operators ===" -ForegroundColor Cyan

# Comparison operators
$num = 10

Write-Host "EQ: $($num -eq 10)"
Write-Host "NE: $($num -ne 5)"
Write-Host "GT: $($num -gt 5)"
Write-Host "GE: $($num -ge 10)"
Write-Host "LT: $($num -lt 20)"
Write-Host "LE: $($num -le 10)"

# String comparison
$str = "PowerShell"
Write-Host "Like: $($str -like '*Shell')"
Write-Host "Match: $($str -match 'Power')"

Write-Host "`nExercise complete!" -ForegroundColor Green