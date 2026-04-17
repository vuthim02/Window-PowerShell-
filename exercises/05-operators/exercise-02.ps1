# Exercise 02: Logical and Containment Operators
# Module 5: Operators and Expressions

Write-Host "=== Exercise 2: Logical and Containment ===" -ForegroundColor Cyan

# Logical operators
$a = $true
$b = $false

Write-Host "AND: $($a -and $b)"
Write-Host "OR: $($a -or $b)"
Write-Host "NOT: $(-not $a)"
Write-Host "XOR: $($a -xor $b)"

# Containment operators
$numbers = 1..5
Write-Host "In: $(3 -in $numbers)"
Write-Host "NotIn: $(10 -notin $numbers)"
Write-Host "Contains: $($numbers -contains 3)"
Write-Host "NotContains: $($numbers -notcontains 10)"

Write-Host "`nExercise complete!" -ForegroundColor Green