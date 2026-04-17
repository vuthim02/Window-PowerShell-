<#
.SYNOPSIS
    Get system information

.DESCRIPTION
    Collects and displays comprehensive system information
    
.OUTPUTS
    System information object
#>
[CmdletBinding()]
param()

function Get-SystemInfo {
    $os = Get-CimInstance Win32_OperatingSystem
    $cs = Get-CimInstance Win32_ComputerSystem
    $cpu = Get-CimInstance Win32_Processor
    
    [PSCustomObject]@{
        ComputerName = $os.CSName
        OS = $os.Caption
        OSVersion = $os.Version
        Architecture = $os.OSArchitecture
        Manufacturer = $cs.Manufacturer
        Model = $cs.Model
        CPU = $cpu.Name
        Cores = $cpu.NumberOfCores
        LogicalProcessors = $cpu.NumberOfLogicalProcessors
        TotalMemoryGB = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)
        Uptime = (Get-Date) - $os.LastBootUpTime
    }
}

Get-SystemInfo | Format-List