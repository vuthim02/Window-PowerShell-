# Solution: Dates
# Module 4

Write-Host "=== Solution: Dates ===" -ForegroundColor Green
$now = Get-Date
Write-Host "Now: $now"
Write-Host "Year: $($now.Year)"
Write-Host "Month: $($now.Month)"
Write-Host "Day: $($now.Day)"
$tomorrow = $now.AddDays(1)
$nextWeek = $now.AddDays(7)
Write-Host "Tomorrow: $tomorrow"
Write-Host "Next Week: $nextWeek"
Write-Host "Short: $($now.ToShortDateString())"
Write-Host "Long: $($now.ToLongDateString())"
Write-Host "Custom: $($now.ToString('yyyy-MM-dd HH:mm'))"
Write-Host "`nSolution complete!" -ForegroundColor Green