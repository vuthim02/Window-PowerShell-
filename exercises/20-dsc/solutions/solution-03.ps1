# Solution: DSC Resources
Write-Host "=== Solution: DSC Resources ===" -ForegroundColor Green
Get-DscResource | Select-Object -First 10
Write-Host "`nSolution complete!" -ForegroundColor Green