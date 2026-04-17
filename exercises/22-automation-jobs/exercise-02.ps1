# Exercise 02: Scheduled Jobs
# Module 22: Automation and Job Management

Write-Host "=== Exercise 2: Scheduled Jobs ===" -ForegroundColor Cyan

# List registered scheduled jobs
Get-ScheduledJob | Select-Object -First 10

Write-Host "`nNote: Requires proper setup and permissions for scheduled tasks" -ForegroundColor Yellow

Write-Host "`nExercise complete!" -ForegroundColor Green