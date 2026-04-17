# Solution: Pipeline Variables
Write-Host "=== Solution: Pipeline Variables ===" -ForegroundColor Green
1..5 | ForEach-Object { "Number: $_" }
1..3 | ForEach-Object { $PSItem * 10 }
$results = 1..10 | Where-Object { $_ % 2 -eq 0 } | ForEach-Object { $_ * 2 }
Write-Host "Results: $results"
Write-Host "`nSolution complete!" -ForegroundColor Green