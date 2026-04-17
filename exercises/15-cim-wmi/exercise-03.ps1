# Exercise 03: WMI vs CIM
# Module 15: CIM and WMI

Write-Host "=== Exercise 3: WMI vs CIM ===" -ForegroundColor Cyan

# CIM (preferred)
$cimInfo = Get-CimInstance Win32_OperatingSystem | Select-Object Caption
Write-Host "CIM: $($cimInfo.Caption)"

# Filter and query
Get-CimInstance -ClassName Win32_Process -Filter "Name='powershell*'" | Select-Object Name, ProcessId

Write-Host "`nExercise complete!" -ForegroundColor Green