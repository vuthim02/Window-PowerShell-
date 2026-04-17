# Solution: For/ForEach
Write-Host "=== Solution: For/ForEach ===" -ForegroundColor Green
for ($i = 1; $i -le 5; $i++) { Write-Host "For: $i" }
1..5 | ForEach-Object { Write-Host "ForEach: $_" }
$items = @("apple", "banana", "cherry")
foreach ($item in $items) { Write-Host "Item: $item" }
Write-Host "`nSolution complete!" -ForegroundColor Green