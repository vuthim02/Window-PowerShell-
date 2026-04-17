# Solution: Partial Splatting
Write-Host "=== Solution: Partial Splatting ===" -ForegroundColor Green
$commonParams = @{ErrorAction="SilentlyContinue"}
Get-Process @commonParams -Name PowerShell* | Select-Object -First 5
Get-Service @commonParams | Select-Object -First 5
Write-Host "`nSolution complete!" -ForegroundColor Green