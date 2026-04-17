# Exercise 01: Background Jobs
# Module 22: Automation and Job Management

Write-Host "=== Exercise 1: Background Jobs ===" -ForegroundColor Cyan

# Start a background job
$job = Start-Job -ScriptBlock { 
    Get-Process | Measure-Object | Select-Object -ExpandProperty Count 
}
Wait-Job $job | Out-Null
$result = Receive-Job $job
Write-Host "Process count: $result"
Remove-Job $job

Write-Host "`nExercise complete!" -ForegroundColor Green