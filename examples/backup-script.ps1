<#
.SYNOPSIS
    Backup files and folders

.DESCRIPTION
    Creates timestamped backups of files and folders
#>
param(
    [Parameter(Mandatory)]
    [string[]]$Path,
    
    [string]$Destination = "$env:USERPROFILE\Backups",
    
    [switch]$Compress
)

$timestamp = Get-Date -Format 'yyyyMMdd_HHmmss'

if (!(Test-Path $Destination)) {
    New-Item -Path $Destination -ItemType Directory -Force | Out-Null
}

foreach ($sourcePath in $Path) {
    $name = Split-Path $sourcePath -Leaf
    $backupName = "${name}_$timestamp"
    
    if ($Compress) {
        $zipPath = Join-Path $Destination "$backupName.zip"
        Compress-Archive -Path $sourcePath -DestinationPath $zipPath -Force
        Write-Host "Backed up: $sourcePath -> $zipPath"
    } else {
        $targetPath = Join-Path $Destination $backupName
        Copy-Item -Path $sourcePath -Destination $targetPath -Recurse -Force
        Write-Host "Backed up: $sourcePath -> $targetPath"
    }
}

Write-Host "`nBackup complete!" -ForegroundColor Green