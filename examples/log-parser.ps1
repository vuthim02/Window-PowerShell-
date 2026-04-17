<#
.SYNOPSIS
    Parse common log files

.DESCRIPTION
    Parses and analyzes log files
#>
param(
    [Parameter(Mandatory)]
    [string]$Path,
    
    [string]$Pattern = '.*',
    
    [ValidateSet('INFO', 'WARNING', 'ERROR', 'DEBUG')]
    [string]$Level,
    
    [int]$Last = 0
)

if (!(Test-Path $Path)) {
    Write-Error "File not found: $Path"
    return
}

$content = Get-Content $Path

if ($Level) {
    $levelPattern = switch ($Level) {
        'INFO' { '\[(INFO|Debug)\]' }
        'WARNING' { '\[(Warning|WARN)\]' }
        'ERROR' { '\[(Error|ERR|Exception)\]' }
        'DEBUG' { '\[Debug\]' }
    }
    $content = $content | Where-Object { $_ -match $levelPattern }
}

if ($Pattern -and $Pattern -ne '.*') {
    $content = $content | Where-Object { $_ -match $Pattern }
}

if ($Last -gt 0) {
    $content = $content | Select-Object -Last $Last
}

$content | ForEach-Object {
    [PSCustomObject]@{
        Line = $_
        Timestamp = if ($_ -match '(\d{4}-\d{2}-\d{2}|\d{2}/\d{2}/\d{4})') { $Matches[1] }
        Level = if ($_ -match '\[(INFO|WARNING|ERROR|DEBUG)\]') { $Matches[1] }
    }
} | Format-Table -AutoSize