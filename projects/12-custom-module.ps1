<#
.SYNOPSIS
    Project 12: Custom PowerShell Module

.DESCRIPTION
    Creating a reusable PowerShell module with multiple functions.
    Installs the module and exports functions.
    
.FUNCTIONS
    - Get-SystemMetrics: Get CPU, Memory, Disk metrics
    - Get-ServiceStatus: Get specific service status
    - Get-EventLogSummary: Get recent event log summary
    - Test-ConnectionPort: Test TCP port connectivity

#>
$ErrorActionPreference = 'Stop'

$modulePath = "$env:USERPROFILE\Documents\PowerShell\Modules\UtilityModule"
$manifestPath = Join-Path $modulePath "UtilityModule.psd1"
$modulePath2 = Join-Path $modulePath "UtilityModule.psm1"

function New-UtilityModule {
    param([string]$Path)
    
    if (-not (Test-Path $Path)) {
        New-Item -Path $Path -ItemType Directory -Force | Out-Null
    }
    
    $manifest = @{
        RootModule = 'UtilityModule.psm1'
        ModuleVersion = '1.0.0'
        GUID = 'xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx'
        Author = 'Course Author'
        Description = 'Utility functions for system administration'
        FunctionsToExport = @('Get-SystemMetrics', 'Get-ServiceStatus', 'Get-EventLogSummary', 'Test-ConnectionPort')
    }
    
    $moduleCode = @'

function Get-SystemMetrics {
    [CmdletBinding()]
    param()
    
    $cpu = Get-CimInstance Win32_Processor
    $os = Get-CimInstance Win32_OperatingSystem
    $cs = Get-CimInstance Win32_ComputerSystem
    $disk = Get-CimInstance Win32_LogicalDisk | Where-Object { $_.DriveType -eq 3 } | Select-Object -First 1
    
    [PSCustomObject]@{
        CPULoad = $cpu.LoadPercentage
        MemoryUsedPct = [math]::Round(($cs.TotalPhysicalMemory - $os.FreePhysicalMemory) / $cs.TotalPhysicalMemory * 100, 1)
        DiskFreePct = [math]::Round($disk.FreeSpace / $disk.Size * 100, 1)
    }
}

function Get-ServiceStatus {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string[]]$Name
    )
    Get-Service -Name $Name | Select-Object Name, Status, StartType, DisplayName
}

function Get-EventLogSummary {
    [CmdletBinding()]
    param(
        [string]$LogName = 'Application',
        [int]$MaxEvents = 10
    )
    Get-WinEvent -LogName $LogName -MaxEvents $MaxEvents | 
        Select-Object TimeCreated, LevelDisplayName, Message
}

function Test-ConnectionPort {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$ComputerName,
        
        [Parameter(Mandatory)]
        [int]$Port,
        
        [int]$Timeout = 5000
    )
    
    try {
        $tcp = New-Object System.Net.Sockets.TcpClient
        $async = $tcp.BeginConnect($ComputerName, $Port, $null, $null)
        $wait = $async.AsyncWaitHandle.WaitOne($Timeout, $false)
        
        if ($wait) {
            $tcp.EndConnect($async)
            $tcp.Close()
            Write-Output "$ComputerName`:$Port - Open"
        } else {
            $tcp.Close()
            Write-Output "$ComputerName`:$Port - Timed out"
        }
    } catch {
        Write-Output "$ComputerName`:$Port - Closed ($($_.Exception.Message))"
    }
}

Export-ModuleMember -Function Get-SystemMetrics, Get-ServiceStatus, Get-EventLogSummary, Test-ConnectionPort
'@
    
    $manifest | Export-ModuleManifest -Path $manifestPath -Force
    Set-Content -Path $modulePath2 -Value $moduleCode
    
    $modulePath
}

Write-Host "Creating Utility Module..." -ForegroundColor Cyan
$path = New-UtilityModule -Path $modulePath
Write-Host "Module created at: $path" -ForegroundColor Green

$psModulePath = "$env:USERPROFILE\Documents\PowerShell\Modules"
if (-not (Test-Path $psModulePath)) {
    New-Item -Path $psModulePath -ItemType Directory -Force | Out-Null
}

Write-Host "`nExample usage:" -ForegroundColor Yellow
Write-Host "  Import-Module UtilityModule"
Write-Host "  Get-SystemMetrics"
Write-Host "  Get-ServiceStatus -Name WinDefend"
Write-Host "  Test-ConnectionPort -ComputerName google.com -Port 80"
Write-Host "`nModule complete!" -ForegroundColor Green