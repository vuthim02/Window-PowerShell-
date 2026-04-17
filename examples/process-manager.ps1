<#
.SYNOPSIS
    Process manager utility

.DESCRIPTION
    Find and manage processes by various criteria
#>
param(
    [string]$Name,
    [string]$User,
    [int]$MinMemoryMB = 0,
    [switch]$ShowHandles
)

if ($Name) {
    Get-Process -Name $Name -ErrorAction SilentlyContinue | ForEach-Object {
        [PSCustomObject]@{
            Name = $_.Name
            PID = $_.Id
            MemoryMB = [math]::Round($_.WorkingSet64 / 1MB, 2)
            CPU = $_.CPU
            Handles = $_.HandleCount
            StartTime = $_.StartTime
        }
    } | Format-Table -AutoSize
}

if ($MinMemoryMB -gt 0) {
    Get-Process | Where-Object { $_.WorkingSet64 / 1MB -gt $MinMemoryMB } | 
        Sort-Object -Property WorkingSet64 -Descending |
        Select-Object -First 20 | Format-Table Name, Id, @{N='MemoryMB';E={[math]::Round($_.WorkingSet64/1MB,2)}} -AutoSize
}

if ($ShowHandles) {
    Get-Process | Sort-Object -Property HandleCount -Descending |
        Select-Object -First 20 | Format-Table Name, Id, HandleCount -AutoSize
}