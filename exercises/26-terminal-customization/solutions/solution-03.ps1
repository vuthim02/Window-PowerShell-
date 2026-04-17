# Solution: Colors
Write-Host "=== Solution: Colors ===" -ForegroundColor Green
$colors = [System.ConsoleColor].GetEnumValues()
Write-Host "Colors: $($colors -join ', ')"
Write-Host "`nSolution complete!" -ForegroundColor Green