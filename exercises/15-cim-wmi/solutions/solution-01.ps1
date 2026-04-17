# Solution: CIM
Write-Host "=== Solution: CIM ===" -ForegroundColor Green
Get-CimClass -Namespace root/cimv2 | Where-Object { $_.CimClassName -like 'Win32_*' } | Select-Object -First 5
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, Architecture
Write-Host "`nSolution complete!" -ForegroundColor Green