# Solution: If/Else
Write-Host "=== Solution: If/Else ===" -ForegroundColor Green
$number = 10
if ($number -gt 0) { Write-Host "Positive" }
elseif ($number -lt 0) { Write-Host "Negative" }
else { Write-Host "Zero" }
$day = 3
switch ($day) {
    1 { Write-Host "Monday" }
    2 { Write-Host "Tuesday" }
    3 { Write-Host "Wednesday" }
    4 { Write-Host "Thursday" }
    5 { Write-Host "Friday" }
    default { Write-Host "Weekend" }
}
Write-Host "`nSolution complete!" -ForegroundColor Green