# Solution: Select
Write-Host "=== Solution: Select ===" -ForegroundColor Green
Get-Process | Select-Object Name, Id, CPU | Select-Object -First 5
Get-Process | Select-Object Name, @{N='MB';E={[math]::Round($_.WorkingSet64/1MB,2)}} | Select-Object -First 5
$services = Get-Service | Select-Object -First 3
$services | Select-Object -ExpandProperty Status
Write-Host "`nSolution complete!" -ForegroundColor Green