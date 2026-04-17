# Solution: Win32 Classes
Write-Host "=== Solution: Win32 Classes ===" -ForegroundColor Green
Get-CimInstance Win32_ComputerSystem | Select-Object Name, Manufacturer, Model
Get-CimInstance Win32_BIOS | Select-Object SerialNumber, Version
Get-CimInstance Win32_LogicalDisk | Select-Object DeviceID, Size, FreeSpace
Write-Host "`nSolution complete!" -ForegroundColor Green