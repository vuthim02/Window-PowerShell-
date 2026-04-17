<#
.SYNOPSIS
    System health check

.DESCRIPTION
    Performs comprehensive system health check
#>
param([switch]$Detailed)

Write-Host "=== System Health Check ===" -ForegroundColor Cyan

$os = Get-CimInstance Win32_OperatingSystem
$cs = Get-CimInstance Win32_ComputerSystem

Write-Host "`n--- System ---" -ForegroundColor Yellow
Write-Host "Computer: $($cs.Name)"
Write-Host "OS: $($os.Caption)"

$memUsed = [math]::Round(($cs.TotalPhysicalMemory - $cs.FreePhysicalMemory) / 1GB, 2)
$memTotal = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)
Write-Host "Memory: $memUsed / $memTotal GB ($([math]::Round($memUsed/$memTotal*100))%)"

Write-Host "`n--- Services ---" -ForegroundColor Yellow
$critical = @('WinDefend', 'wuauserv', 'Spooler')
foreach ($svc in $critical) {
    $s = Get-Service -Name $svc -ErrorAction SilentlyContinue
    if ($s) {
        $color = if ($s.Status -eq 'Running') { 'Green' } else { 'Red' }
        Write-Host "$($s.DisplayName): $($s.Status)" -ForegroundColor $color
    }
}

Write-Host "`n--- Disk ---" -ForegroundColor Yellow
Get-CimInstance Win32_LogicalDisk | Where-Object { $_.DriveType -eq 3 } | ForEach-Object {
    $free = [math]::Round($_.FreeSpace / 1GB, 2)
    $size = [math]::Round($_.Size / 1GB, 2)
    $pct = [math]::Round($free / $size * 100)
    $color = if ($pct -gt 10) { 'Green' } else { 'Red' }
    Write-Host "$($_.DeviceID): $free GB free ($pct%)" -ForegroundColor $color
}

if ($Detailed) {
    Write-Host "`n--- Processes ---" -ForegroundColor Yellow
    Get-Process | Sort-Object -Property WorkingSet64 -Descending | Select-Object -First 10 | Format-Table Name, Id, @{N='MemoryMB';E={[math]::Round($_.WorkingSet64/1MB,2)}} -AutoSize
}