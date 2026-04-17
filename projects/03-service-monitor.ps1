<#
.SYNOPSIS
    Project 3: Service Monitor

.DESCRIPTION
    Monitors Windows services and alerts on status changes.
    Can run continuously or once.
    
.FEATURES
    - Monitor specific services
    - Continuous monitoring with interval
    - Alert on status changes
    - Export status to file

#>
param(
    [string[]]$Services = @('WinDefend', 'wuauserv', 'Spooler'),
    [int]$Interval = 30,
    [switch]$Continuous,
    [string]$LogFile
)

$serviceStates = @{}

function Get-ServiceInfo {
    param([string[]]$Names)
    foreach ($name in $Names) {
        $svc = Get-Service -Name $name -ErrorAction SilentlyContinue
        if ($svc) {
            [PSCustomObject]@{
                Name = $svc.Name
                DisplayName = $svc.DisplayName
                Status = $svc.Status
                StartType = $svc.StartType
            }
        }
    }
}

function Write-Log {
    param([string]$Message)
    if ($LogFile) {
        $timestamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
        "$timestamp - $Message" | Out-File -FilePath $LogFile -Append
    }
}

Write-Host "Service Monitor" -ForegroundColor Cyan
Write-Host "Watching: $($Services -join ', ')" -ForegroundColor Gray
if ($Continuous) {
    Write-Host "Interval: $Interval seconds" -ForegroundColor Gray
}

Write-Log "Service Monitor started"

do {
    Clear-Host
    Write-Host "--- $(Get-Date -Format 'HH:mm:ss') ---" -ForegroundColor Cyan
    
    $current = Get-ServiceInfo -Names $Services
    $current | Format-Table -AutoSize
    
    foreach ($svc in $current) {
        $prev = $serviceStates[$svc.Name]
        if ($prev -and $prev.Status -ne $svc.Status) {
            $alert = "ALERT: $($svc.Name) changed from $prev.Status to $($svc.Status)"
            Write-Host $alert -ForegroundColor Red
            Write-Log $alert
        }
        $serviceStates[$svc.Name] = $svc
    }
    
    if (-not $Continuous) { break }
    Start-Sleep -Seconds $Interval
} while ($true)

Write-Log "Service Monitor stopped"