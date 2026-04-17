# Solution: DSC
Write-Host "=== Solution: DSC ===" -ForegroundColor Green
Get-DscResource | Select-Object -First 10
Write-Host "`nSolution complete!" -ForegroundColor Green