# Solution: PSModulePath
Write-Host "=== Solution: PSModulePath ===" -ForegroundColor Green
$PSModulePath -split ';' | ForEach-Object { Write-Host $_ }
Get-ChildItem $env:PSModulePath -Directory | Select-Object -First 10
Write-Host "`nSolution complete!" -ForegroundColor Green