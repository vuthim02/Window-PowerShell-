# Exercise 02: Win32 Classes
# Module 15: CIM and WMI

Write-Host "=== Exercise 2: Win32 Classes ===" -ForegroundColor Cyan

# Computer info
Get-CimInstance Win32_ComputerSystem | Select-Object Name, Manufacturer, Model

# BIOS info
Get-CimInstance Win32_BIOS | Select-Object SerialNumber, Version

# Volume info
Get-CimInstance Win32_LogicalDisk | Select-Object DeviceID, Size, FreeSpace

Write-Host "`nExercise complete!" -ForegroundColor Green