# Solution: Variables
# Module 4

Write-Host "=== Solution: Variables ===" -ForegroundColor Green
$name = "John"; $age = 30; $price = 19.99; $isActive = $true
Write-Host "Name: $name ($($name.GetType().Name))"
Write-Host "Age: $age ($($age.GetType().Name))"
Write-Host "Price: $price ($($price.GetType().Name))"
Write-Host "Active: $isActive ($($isActive.GetType().Name))"
$intString = "42"; $castInt = [int]$intString
Write-Host "Cast: $castInt ($($castInt.GetType().Name))"
Write-Host "`nSolution complete!" -ForegroundColor Green