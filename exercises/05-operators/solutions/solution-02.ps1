# Solution: Logical
Write-Host "=== Solution: Logical ===" -ForegroundColor Green
$a = $true; $b = $false
Write-Host "AND: $($a -and $b)"
Write-Host "OR: $($a -or $b)"
Write-Host "NOT: $(-not $a)"
Write-Host "XOR: $($a -xor $b)"
$numbers = 1..5
Write-Host "In: $(3 -in $numbers)"
Write-Host "NotIn: $(10 -notin $numbers)"
Write-Host "Contains: $($numbers -contains 3)"
Write-Host "NotContains: $($numbers -notcontains 10)"
Write-Host "`nSolution complete!" -ForegroundColor Green