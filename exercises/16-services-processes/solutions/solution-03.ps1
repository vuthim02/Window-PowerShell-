# Solution: Process Properties
Write-Host "=== Solution: Process Properties ===" -ForegroundColor Green
$proc = Get-Process -Id $PID
Write-Host "StartTime: $($proc.StartTime)"
Write-Host "Threads: $($proc.Threads.Count)"
Write-Host "Handles: $($proc.HandleCount)"
Write-Host "WorkingSet: $([math]::Round($proc.WorkingSet64/1MB,2)) MB"
Write-Host "`nSolution complete!" -ForegroundColor Green