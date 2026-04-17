<#
.SYNOPSIS
    Monitor Windows services

.DESCRIPTION
    Monitors specified services and alerts on status changes
#>
param(
    [string[]]$ServiceNames = @('WinDefend', 'wuauserv', 'Spooler'),
    [int]$RefreshInterval = 30
)

$serviceStates = @{}

function Get-ServiceStatus {
    foreach ($name in $ServiceNames) {
        try {
            $service = Get-Service -Name $name -ErrorAction Stop
            [PSCustomObject]@{
                Name = $service.Name
                DisplayName = $service.DisplayName
                Status = $service.Status
                StartType = $service.StartType
            }
        } catch {
            Write-Warning "Service '$name' not found"
        }
    }
}

Write-Host "Monitoring services... Press Ctrl+C to stop" -ForegroundColor Yellow

while ($true) {
    Clear-Host
    Write-Host "=== Service Monitor ===" -ForegroundColor Cyan
    Write-Host "Refresh: every $RefreshInterval seconds`n" -ForegroundColor Gray
    
    $currentServices = Get-ServiceStatus
    $currentServices | Format-Table -AutoSize
    
    foreach ($svc in $currentServices) {
        $prevStatus = $serviceStates[$svc.Name]
        if ($prevStatus -and $prevStatus -ne $svc.Status) {
            Write-Warning "Service '$($svc.Name)' changed: $prevStatus -> $($svc.Status)"
        }
        $serviceStates[$svc.Name] = $svc.Status
    }
    
    Start-Sleep -Seconds $RefreshInterval
}