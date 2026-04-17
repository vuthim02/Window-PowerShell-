<#
.SYNOPSIS
    Project 10: Application Deployment

.DESCRIPTION
    Automated application deployment with rollback support.
    
.FEATURES
    - Pre-deployment checks
    - Backup before deploy
    - Deployment steps
    - Rollback capability
    - Deployment logging

#>
param(
    [Parameter(Mandatory=$true)]
    [string]$PackagePath,
    
    [Parameter(Mandatory=$true)]
    [string]$DestinationPath,
    
    [switch]$Rollback,
    [switch]$WhatIf
)

$deployLog = "$env:TEMP\deploy_$(Get-Date -Format 'yyyyMMddHHmmss').log"

function Write-DeployLog {
    param([string]$Message)
    $entry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') - $Message"
    Write-Host $entry -ForegroundColor Cyan
    $entry | Out-File -FilePath $deployLog -Append
}

function Test-Prerequisites {
    $passed = $true
    
    if (-not (Test-Path $PackagePath)) {
        Write-DeployLog "ERROR: Package not found: $PackagePath"
        $passed = $false
    }
    
    if (Get-Process -Name "*app*" -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle }) {
        Write-DeployLog "WARNING: Application may be running"
    }
    
    return $passed
}

function Start-Backup {
    if (Test-Path $DestinationPath) {
        $backupPath = "$DestinationPath.backup_$(Get-Date -Format 'yyyyMMddHHmmss')"
        Copy-Item -Path $DestinationPath -Destination $backupPath -Recurse -Force
        Write-DeployLog "Backup created: $backupPath"
        return $backupPath
    }
    return $null
}

function Start-Deployment {
    Write-DeployLog "Starting deployment..."
    
    if (-not (Test-Prerequisites)) {
        Write-DeployLog "ERROR: Prerequisites check failed"
        return $false
    }
    
    $backup = Start-Backup
    
    Remove-Item -Path $DestinationPath -Recurse -Force -ErrorAction SilentlyContinue
    New-Item -Path $DestinationPath -ItemType Directory -Force | Out-Null
    
    Copy-Item -Path "$PackagePath\*" -Destination $DestinationPath -Recurse -Force
    
    Write-DeployLog "Deployment complete!"
    return $true
}

function Start-Rollback {
    param([string]$BackupPath)
    Write-DeployLog "Rolling back..."
    
    Remove-Item -Path $DestinationPath -Recurse -Force -ErrorAction SilentlyContinue
    Copy-Item -Path $BackupPath -Destination $DestinationPath -Recurse -Force
    
    Write-DeployLog "Rollback complete!"
}

Write-Host "=== Application Deployment ===" -ForegroundColor Cyan
Write-Host "Package: $PackagePath" -ForegroundColor Gray
Write-Host "Destination: $DestinationPath" -ForegroundColor Gray

if ($WhatIf) {
    Write-Host "`n[WHATIF] Would run deployment" -ForegroundColor Yellow
    exit 0
}

if ($Rollback) {
    Write-DeployLog "Rollback mode"
    $latest = Get-ChildItem -Path "$DestinationPath.backup_*" | Sort-Object -Descending | Select-Object -First 1
    if ($latest) {
        Start-Rollback -BackupPath $latest.FullName
    }
} else {
    $success = Start-Deployment
    if (-not $success) {
        Write-DeployLog "Deployment failed - check log for details"
    }
}