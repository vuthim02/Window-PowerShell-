<#
.SYNOPSIS
    Project 1: System Information Utility

.DESCRIPTION
    A comprehensive system information gathering utility that displays:
    - Computer name and OS information
    - CPU details
    - Memory usage
    - Disk space
    - Network adapters
    - Running processes count
    
.COMPLETION
    1. Get basic computer info using Get-ComputerInfo or CIM
    - 2. Get CPU info using Get-CimInstance Win32_Processor
    - 3. Get memory using Get-CimInstance Win32_OperatingSystem
    - 4. Get disk space using Get-CimInstance Win32_LogicalDisk
    - 5. Get network info using Get-NetAdapter or Get-CimInstance
    - 6. Get process count using Get-Process | Measure-Object
    
#>

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "    System Information Utility       " -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan

$computer = Get-CimInstance Win32_ComputerSystem
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor
$disks = Get-CimInstance Win32_LogicalDisk | Where-Object { $_.DriveType -eq 3 }

Write-Host "`n--- Computer ---" -ForegroundColor Yellow
Write-Host "Name    : $($computer.Name)"
Write-Host "Manufacturer: $($computer.Manufacturer)"
Write-Host "Model   : $($computer.Model)"

Write-Host "`n--- Operating System ---" -ForegroundColor Yellow
Write-Host "OS     : $($os.Caption)"
Write-Host "Version: $($os.Version)"
Write-Host "Arch   : $($os.OSArchitecture)"

Write-Host "`n--- Processor ---" -ForegroundColor Yellow
Write-Host "CPU    : $($cpu.Name)"
Write-Host "Cores  : $($cpu.NumberOfCores)"
Write-Host "Logical: $($cpu.NumberOfLogicalProcessors)"
Write-Host "Speed  : $($cpu.MaxClockSpeed) MHz"

Write-Host "`n--- Memory ---" -ForegroundColor Yellow
$totalMem = [math]::Round($computer.TotalPhysicalMemory / 1GB, 2)
$freeMem = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
$usedMem = [math]::Round($totalMem - ($freeMem / 1024), 2)
Write-Host "Total  : $totalMem GB"
Write-Host "Used   : $usedMem GB"
Write-Host "Free   : $freeMem GB"

Write-Host "`n--- Disk Space ---" -ForegroundColor Yellow
foreach ($disk in $disks) {
    $free = [math]::Round($disk.FreeSpace / 1GB, 2)
    $size = [math]::Round($disk.Size / 1GB, 2)
    $pct = [math]::Round($free / $size * 100)
    Write-Host "$($disk.DeviceID) $size GB ($pct% free)"
}

Write-Host "`n--- Quick Stats ---" -ForegroundColor Yellow
Write-Host "Processes: $((Get-Process).Count)"
Write-Host "Services : $((Get-Service).Count)"

Write-Host "`n=====================================" -ForegroundColor Cyan
Write-Host "Complete!" -ForegroundColor Green