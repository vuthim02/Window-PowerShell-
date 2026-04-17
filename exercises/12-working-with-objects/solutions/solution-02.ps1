# Solution: Methods
Write-Host "=== Solution: Methods ===" -ForegroundColor Green
$str = "PowerShell"
Write-Host "Upper: $($str.ToUpper())"
Write-Host "Length: $($str.Length)"
$now = Get-Date
Write-Host "AddDays: $($now.AddDays(7))"
$numbers = 1..5
Write-Host "Sum: $($numbers | Measure-Object -Sum).Sum"
Write-Host "`nSolution complete!" -ForegroundColor Green