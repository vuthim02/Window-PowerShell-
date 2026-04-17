# Solution: Splatting
Write-Host "=== Solution: Splatting ===" -ForegroundColor Green
$params = @{Name="*PowerShell*"; ErrorAction="SilentlyContinue"}
Get-Process @params | Select-Object -First 5
Write-Host "`nSolution complete!" -ForegroundColor Green