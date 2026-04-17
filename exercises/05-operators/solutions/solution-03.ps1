# Solution: Arithmetic
Write-Host "=== Solution: Arithmetic ===" -ForegroundColor Green
Write-Host "Add: $(5 + 3)"
Write-Host "Subtract: $(5 - 3)"
Write-Host "Multiply: $(5 * 3)"
Write-Host "Divide: $(15 / 3)"
Write-Host "Modulus: $(17 % 5)"
$counter = 5; $counter++
Write-Host "Increment: $counter"
$counter--
Write-Host "Decrement: $counter"
$value = 10; $value += 5
Write-Host "+=: $value"
$value -= 3; Write-Host "-=: $value"
Write-Host "`nSolution complete!" -ForegroundColor Green