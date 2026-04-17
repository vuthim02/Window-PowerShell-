# Solution: WMI vs CIM
Write-Host "=== Solution: WMI vs CIM ===" -ForegroundColor Green
$cim = Get-CimInstance Win32_OperatingSystem | Select-Object Caption
Write-Host "CIM: $($cim.Caption)"
Get-CimInstance -ClassName Win32_Process -Filter "Name='powershell*'" | Select-Object Name, ProcessId
Write-Host "`nSolution complete!" -ForegroundColor Green