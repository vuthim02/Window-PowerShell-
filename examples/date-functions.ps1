<#
.SYNOPSIS
    Common date utility functions

.DESCRIPTION
    Provides date manipulation functions
#>

function Get-DateInfo {
    param(
        [datetime]$Date = (Get-Date)
    )
    
    [PSCustomObject]@{
        Date = $Date
        DateOnly = $Date.Date
        TimeOnly = $Date.TimeOfDay
        Year = $Date.Year
        Month = $Date.Month
        Day = $Date.Day
        Hour = $Date.Hour
        Minute = $Date.Minute
        DayOfWeek = $Date.DayOfWeek
        DayOfYear = $Date.DayOfYear
        Quarter = [math]::Ceiling($Date.Month / 3)
    }
}

function Get-DateRange {
    param(
        [datetime]$StartDate,
        [datetime]$EndDate
    )
    
    $current = $StartDate
    while ($current -le $EndDate) {
        $current
        $current = $current.AddDays(1)
    }
}

function Get-BusinessDays {
    param(
        [datetime]$StartDate,
        [datetime]$EndDate
    )
    
    $days = 0
    $current = $StartDate
    while ($current -le $EndDate) {
        if ($current.DayOfWeek -notin 'Saturday', 'Sunday') {
            $days++
        }
        $current = $current.AddDays(1)
    }
    return $days
}

function Convert-TimeZone {
    param(
        [datetime]$DateTime,
        [string]$FromTimeZone = 'UTC',
        [string]$ToTimeZone = 'Eastern Standard Time'
    )
    
    $tz = [System.TimeZoneInfo]::FindSystemTimeZoneById($ToTimeZone)
    [System.TimeZoneInfo]::ConvertTimeFromUtc($DateTime, $tz)
}

Export-ModuleMember -Function Get-DateInfo, Get-DateRange, Get-BusinessDays, Convert-TimeZone