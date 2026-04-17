# Solution: Jobs
Write-Host "=== Solution: Jobs ===" -ForegroundColor Green
$job = Start-Job -ScriptBlock { Get-Process | Measure-Object | Select-Object -ExpandProperty Count }
Wait-Job $job | Out-Null
$result = Receive-Job $job
Write-Host "Count: $result"
Remove-Job $job
Write-Host "`nSolution complete!" -ForegroundColor Green