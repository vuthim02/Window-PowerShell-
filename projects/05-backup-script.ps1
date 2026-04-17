<#
.SYNOPSIS
    Project 5: Backup Script

.DESCRIPTION
    Creates timestamped backups with compression support.
    
.FEATURES
    - Multiple source paths
    - Compression option
    - Retention policy
    - Backup verification
    - Logging

#>
param(
    [Parameter(Mandatory=$true)]
    [string[]]$Paths,
    
    [string]$Destination = "$env:USERPROFILE\Backups",
    
    [switch]$Compress,
    
    [int]$RetentionDays = 30,
    
    [switch]$Verify
)

$timestamp = Get-Date -Format 'yyyyMMdd_HHmmss'
$logFile = Join-Path $destination "backup_$timestamp.log"

function Write-Log {
    param([string]$Message)
    $entry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') - $Message"
    Write-Host $entry
    if (Test-Path (Split-Path $logFile -Parent)) {
        $entry | Out-File -FilePath $logFile -Append
    }
}

if (-not (Test-Path $destination)) {
    New-Item -Path $destination -ItemType Directory -Force | Out-Null
}

Write-Log "Backup started"

foreach ($srcPath in $Paths) {
    if (-not (Test-Path $srcPath)) {
        Write-Log "WARNING: Path not found: $srcPath"
        continue
    }
    
    $name = Split-Path $srcPath -Leaf
    $backupName = "${name}_$timestamp"
    
    if ($Compress) {
        $destFile = Join-Path $destination "$backupName.zip"
        Compress-Archive -Path $srcPath -DestinationPath $destFile -Force
        Write-Log "Compressed: $srcPath -> $destFile"
        
        if ($Verify) {
            if ((Get-Item $destFile).Length -gt 0) {
                Write-Log "Verified: $backupName.zip"
            } else {
                Write-Log "ERROR: Verification failed for $backupName.zip"
            }
        }
    } else {
        $destPath = Join-Path $destination $backupName
        Copy-Item -Path $srcPath -Destination $destPath -Recurse -Force
        Write-Log "Copied: $srcPath -> $destPath"
    }
}

$backups = Get-ChildItem -Path $destination -Filter "*$timestamp*" -ErrorAction SilentlyContinue
Write-Log "Backed up $($backups.Count) items"

if ($RetentionDays -gt 0) {
    $cutoff = (Get-Date).AddDays(-$RetentionDays)
    $oldBackups = Get-ChildItem -Path $destination -File | Where-Object { $_.LastWriteTime -lt $cutoff }
    $oldBackups | Remove-Item -Force -ErrorAction SilentlyContinue
    Write-Log "Removed $($oldBackups.Count) old backups (retention: $RetentionDays days)"
}

Write-Log "Backup completed"