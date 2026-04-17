# Solution: Array Methods
Write-Host "=== Solution: Array Methods ===" -ForegroundColor Green
$numbers = @(1, 2, 3, 4, 5)
$filtered = $numbers | Where-Object { $_ -gt 2 }
Write-Host "Where > 2: $filtered"
$squared = $numbers | ForEach-Object { $_ * 2 }
Write-Host "Squared: $squared"
$unsorted = @(5, 2, 8, 1)
$sorted = $unsorted | Sort-Object
Write-Host "Sorted: $sorted"
$withDupes = @(1, 2, 2, 3, 3, 3)
$unique = $withDupes | Select-Object -Unique
Write-Host "Unique: $unique"
Write-Host "`nSolution complete!" -ForegroundColor Green