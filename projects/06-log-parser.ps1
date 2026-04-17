<#
.SYNOPSIS
    Project 6: Log Parser

.DESCRIPTION
    Parses and analyzes log files with filtering and pattern matching.
    
.FEATURES
    - Multiple log levels
    - Pattern matching
    - Time range filtering
    - Statistics
    - Export results

#>
param(
    [Parameter(Mandatory=$true)]
    [string]$LogPath,
    
    [string]$Pattern,
    
    [ValidateSet('INFO', 'WARNING', 'ERROR', 'DEBUG')]
    [string]$Level,
    
    [datetime]$StartTime,
    [datetime]$EndTime,
    
    [int]$Tail,
    
    [switch]$Stats,
    [switch]$Export
)

if (-not (Test-Path $LogPath)) {
    Write-Error "Log file not found: $LogPath"
    exit 1
}

Write-Host "Parsing: $LogPath" -ForegroundColor Cyan

$content = Get-Content $LogPath

if ($Level) {
    $levelRegex = switch ($Level) {
        'INFO'   { '\[(INFO|Info)\]|\bINFO\b' }
        'WARNING' { '\[(WARN|Warning)\]|\b(WARN|WARNING)\b' }
        'ERROR'  { '\[(ERROR|Error|Exception)\]|\b(ERROR|Exception)\b' }
        'DEBUG'  { '\[(DEBUG|Debug)\]|\bDEBUG\b' }
    }
    $content = $content | Where-Object { $_ -match $levelRegex }
}

if ($Pattern) {
    $content = $content | Where-Object { $_ -match $Pattern }
}

if ($StartTime) {
    $content = $content | Where-Object { $_ -match '(\d{4}-\d{2}-\d{2})' } | 
        Where-Object { [datetime]$Matches[1] -ge $StartTime }
}

if ($EndTime) {
    $content = $content | Where-Object { $_ -match '(\d{4}-\d{2}-\d{2})' } | 
        Where-Object { [datetime]$Matches[1] -le $EndTime }
}

if ($Tail) {
    $content = $content | Select-Object -Last $Tail
}

if ($Stats) {
    Write-Host "`n--- Statistics ---" -ForegroundColor Yellow
    $content | ForEach-Object {
        if ($_ -match '\[(INFO|WARNING|ERROR|DEBUG)\]') { $Matches[1] }
    } | Group-Object | ForEach-Object {
        Write-Host "$($_.Name): $($_.Count)"
    }
} else {
    $content | Select-Object -First 100 | ForEach-Object {
        $color = switch -Regex ($_) {
            'ERROR|Exception' { 'Red' }
            'WARNING|WARN' { 'Yellow' }
            'DEBUG' { 'Gray' }
            default { 'White' }
        }
        Write-Host $_ -ForegroundColor $color
    }
}

if ($Export) {
    $exportPath = "$LogPath.parsed.csv"
    $content | ForEach-Object {
        [PSCustomObject]@{
            Line = $_
            Timestamp = if ($_ -match '\d{4}-\d{2}-\d{2}') { $Matches[0] }
            Level = if ($_ -match '\[(INFO|WARNING|ERROR|DEBUG)\]') { $Matches[1] }
        }
    } | Export-Csv -Path $exportPath -NoTypeInformation
    Write-Host "`nExported to: $exportPath" -ForegroundColor Green
}