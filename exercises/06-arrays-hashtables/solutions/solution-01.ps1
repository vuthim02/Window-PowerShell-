# Solution: Arrays
Write-Host "=== Solution: Arrays ===" -ForegroundColor Green
$fruits = @("apple", "banana", "cherry")
$numbers = 1..5
Write-Host "Fruits: $fruits"
Write-Host "Numbers: $numbers"
Write-Host "Count: $($fruits.Count)"
Write-Host "First: $($fruits[0])"
Write-Host "Last: $($fruits[-1])"
$fruits += "orange"
Write-Host "Added: $($fruits[-1])"
Write-Host "`nSolution complete!" -ForegroundColor Green