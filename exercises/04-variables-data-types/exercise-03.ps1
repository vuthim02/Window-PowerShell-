# Exercise 03: Dates and Times
# Module 4: Variables and Data Types

Write-Host "=== Exercise 3: Dates ===" -ForegroundColor Cyan

# Get current date
$now = Get-Date
Write-Host "Now: $now"
Write-Host "Year: $($now.Year)"
Write-Host "Month: $($now.Month)"
Write-Host "Day: $($now.Day)"

# Add time
$tomorrow = $now.AddDays(1)
$nextWeek = $now.AddDays(7)
$yesterday = $now.AddDays(-1)

Write-Host "Tomorrow: $tomorrow"
Write-Host "Next Week: $nextWeek"

# Format dates
Write-Host "Short: $($now.ToShortDateString())"
Write-Host "Long: $($now.ToLongDateString())"
Write-Host "Custom: $($now.ToString('yyyy-MM-dd HH:mm'))"

Write-Host "`nExercise complete!" -ForegroundColor Green