# Solution: Scheduled Jobs
Write-Host "=== Solution: Scheduled Jobs ===" -ForegroundColor Green
Get-ScheduledJob | Select-Object -First 5
Write-Host "`nSolution complete!" -ForegroundColor Green