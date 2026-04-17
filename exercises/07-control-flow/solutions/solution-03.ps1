# Solution: While/Do
Write-Host "=== Solution: While/Do ===" -ForegroundColor Green
$counter = 0
while ($counter -lt 3) { Write-Host "While: $counter"; $counter++ }
$num = 0
do { Write-Host "Do-While: $num"; $num++ } while ($num -lt 3)
$val = 0
do { Write-Host "Do-Until: $val"; $val++ } until ($val -ge 3)
Write-Host "`nSolution complete!" -ForegroundColor Green