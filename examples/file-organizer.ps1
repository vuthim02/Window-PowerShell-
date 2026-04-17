<#
.SYNOPSIS
    Organize files by extension

.DESCRIPTION
    Moves files from source to categorized folders based on extension
#>
param(
    [Parameter(Mandatory)]
    [string]$SourcePath,
    
    [string]$DestinationPath = $SourcePath
)

$extensionMap = @{
    'Documents' = @('.doc', '.docx', '.pdf', '.txt', '.rtf', '.odt')
    'Images' = @('.jpg', '.jpeg', '.png', '.gif', '.bmp', '.svg', '.ico')
    'Videos' = @('.mp4', '.avi', '.mkv', '.mov', '.wmv')
    'Audio' = @('.mp3', '.wav', '.flac', '.aac', '.ogg')
    'Archives' = @('.zip', '.rar', '.7z', '.tar', '.gz')
    'Scripts' = @('.ps1', '.psm1', '.psd1', '.bat', '.cmd')
    'Data' = @('.csv', '.xml', '.json', '.xlsx', '.sql')
}

function Get-Category {
    param([string]$Ext)
    foreach ($category in $extensionMap.Keys) {
        if ($extensionMap[$category] -contains $Ext) {
            return $category
        }
    }
    return 'Other'
}

$files = Get-ChildItem -Path $SourcePath -File
$organized = 0

foreach ($file in $files) {
    $category = Get-Category -Ext $file.Extension.ToLower()
    $targetDir = Join-Path $DestinationPath $category
    
    if (!(Test-Path $targetDir)) {
        New-Item -Path $targetDir -ItemType Directory -Force | Out-Null
    }
    
    $targetPath = Join-Path $targetDir $file.Name
    Move-Item -Path $file.FullName -Destination $targetPath -Force
    $organized++
}

Write-Host "Organized $organized files" -ForegroundColor Green