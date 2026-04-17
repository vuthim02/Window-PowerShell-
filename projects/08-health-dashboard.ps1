<#
.SYNOPSIS
    Project 8: Health Dashboard

.DESCRIPTION
    Comprehensive health monitoring dashboard.
    
.FEATURES
    - System metrics
    - Service status
    - Disk health
    - Security check
    - Auto-refresh
    - Color-coded alerts

#>
param(
    [int]$RefreshInterval = 60,
    [switch]$Continuous,
    [string]$OutputPath,
    [switch]$AsHtml
)

function Get-SystemHealth {
    $os = Get-CimInstance Win32_OperatingSystem
    $cs = Get-CimInstance Win32_ComputerSystem
    $procs = (Get-Process).Count
    $svcs = (Get-Service).Count
    
    [PSCustomObject]@{
        CPULoad = (Get-CimInstance Win32_Processor).LoadPercentage
        MemoryUsedPct = [math]::Round(($cs.TotalPhysicalMemory - $os.FreePhysicalMemory) / $cs.TotalPhysicalMemory * 100, 1)
        DiskFreePct = (Get-CimInstance Win32_LogicalDisk | Where-Object { $_.DriveType -eq 3 } | ForEach-Object { [math]::Round($_.FreeSpace / $_.Size * 100, 1) } | Measure-Object -Minimum).Minimum
        ProcessCount = $procs
        ServiceCount = $svcs
    }
}

function Get-ServiceHealth {
    $critical = @('WinDefend', 'wuauserv', 'Spooler', 'EventLog', 'W32Time')
    $services = Get-Service -Name $critical -ErrorAction SilentlyContinue
    
    $healthy = ($services | Where-Object { $_.Status -eq 'Running' }).Count
    $total = $services.Count
    
    [PSCustomObject]@{
        Healthy = $healthy
        Total = $total
        Status = "$healthy/$total healthy"
        CriticalStatus = ($services | Select-Object Name, Status | ForEach-Object { "$($_.Name): $($_.Status)" }) -join ', '
    }
}

function Show-Dashboard {
    param($SystemHealth, $ServiceHealth)
    
    Clear-Host
    Write-Host " ╔═══════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host " ║     SYSTEM HEALTH DASHBOARD       ║" -ForegroundColor Cyan
    Write-Host " ╠═══════════════════════════════════════╣" -ForegroundColor Cyan
    Write-Host " ║ $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')      ║" -ForegroundColor Gray
    Write-Host " ╚═══════════════════════════════════════╝" -ForegroundColor Cyan
    
    Write-Host "`n┌─ SYSTEM ───────────────────────┐" -ForegroundColor Yellow
    $cpuColor = if ($SystemHealth.CPULoad -lt 70) { 'Green' } elseif ($SystemHealth.CPULoad -lt 90) { 'Yellow' } else { 'Red' }
    Write-Host " │ CPU:  $($SystemHealth.CPULoad)%  " -ForegroundColor $cpuColor
    
    $memColor = if ($SystemHealth.MemoryUsedPct -lt 70) { 'Green' } elseif ($SystemHealth.MemoryUsedPct -lt 90) { 'Yellow' } else { 'Red' }
    Write-Host " │ MEM:  $($SystemHealth.MemoryUsedPct)% " -ForegroundColor $memColor
    
    $diskColor = if ($SystemHealth.DiskFreePct -gt 15) { 'Green' } elseif ($SystemHealth.DiskFreePct -gt 5) { 'Yellow' } else { 'Red' }
    Write-Host " │ DISK: $($SystemHealth.DiskFreePct)% free   " -ForegroundColor $diskColor
    Write-Host " │ PROC: $($SystemHealth.ProcessCount)        " -ForegroundColor White
    Write-Host " │ SERV: $($SystemHealth.ServiceCount)        " -ForegroundColor White
    Write-Host " └──────────────────────────────┘" -ForegroundColor Yellow
    
    Write-Host "`n┌─ SERVICES ─────────────────────┐" -ForegroundColor Yellow
    $svcColor = if ($ServiceHealth.Healthy -eq $ServiceHealth.Total) { 'Green' } else { 'Red' }
    Write-Host " │ $($ServiceHealth.Status)           " -ForegroundColor $svcColor
    Write-Host " └──────────────────────────────┘" -ForegroundColor Yellow
    
    if ($Continuous) {
        Write-Host "`nRefresh: every $RefreshInterval seconds (Ctrl+C to stop)" -ForegroundColor Gray
    }
}

do {
    $sysHealth = Get-SystemHealth
    $svcHealth = Get-ServiceHealth
    
    if ($OutputPath -and $AsHtml) {
        $html = @"
<h1>System Health Dashboard</h1>
<p>Updated: $(Get-Date)</p>
<table border="1">
<tr><th>CPU</th><th>Memory</th><th>Disk Free</th><th>Processes</th><th>Services</th></tr>
<tr><td>$($sysHealth.CPULoad)%</td><td>$($sysHealth.MemoryUsedPct)%</td><td>$($sysHealth.DiskFreePct)%</td><td>$($sysHealth.ProcessCount)</td><td>$($sysHealth.ServiceCount)</td></tr>
</table>
"@
        $html | Out-File -FilePath $OutputPath
    } else {
        Show-Dashboard -SystemHealth $sysHealth -ServiceHealth $svcHealth
    }
    
    if (-not $Continuous) { break }
    Start-Sleep -Seconds $RefreshInterval
} while ($true)