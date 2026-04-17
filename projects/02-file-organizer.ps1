<#
.SYNOPSIS
    Project 2: File Organizer

.DESCRIPTION
    Organizes files in a directory by moving them into categorized
    subdirectories based on file extensions.
    
.CATEGORIES
    - Documents: .doc, .docx, .pdf, .txt, .rtf
    - Images: .jpg, .jpeg, .png, .gif, .bmp
    - Videos: .mp4, .avi, .mkv, .mov
    - Audio: .mp3, .wav, .flac
    - Scripts: .ps1, .psm1, .bat, .cmd
    - Data: .csv, .xml, .json

#>
param(
    [Parameter(Mandatory=$true)]
    [string]$SourceDirectory,
    
    [switch]$Copy,
    [switch]$Preview
)

$categories = @{
    'Documents' = @('.doc', '.docx', '.pdf', '.txt', '.rtf', '.odt', '.xls', '.xlsx', '.ppt', '.pptx')
    'Images' = @('.jpg', '.jpeg', '.png', '.gif', '.bmp', '.svg', '.ico', '.webp')
    'Videos' = @('.mp4', '.avi', '.mkv', '.mov', '.wmv', '.flv')
    'Audio' = @('.mp3', '.wav', '.flac', '.aac', '.ogg', '.wma')
    'Archives' = @('.zip', '.rar', '.7z', '.tar', '.gz')
    'Scripts' = @('.ps1', '.psm1', '.psd1', '.bat', '.cmd', '.sh')
    'Data' = @('.csv', '.xml', '.json', '.sql', '.db')
    'Executables' = @('.exe', '.msi', '.dll')
}

function Get-FileCategory {
    param([string]$Extension)
    foreach ($cat in $categories.Keys) {
        if ($categories[$cat] -contains $Extension.ToLower()) {
            return $cat
        }
    }
    return 'Other'
}

if (-not (Test-Path $SourceDirectory)) {
    Write-Error "Directory not found: $SourceDirectory"
    exit 1
}

if ($Copy) {
    Write-Host "Mode: COPY" -ForegroundColor Yellow
} else {
    Write-Host "Mode: MOVE" -ForegroundColor Yellow
}

$files = Get-ChildItem -Path $SourceDirectory -File
$moved = 0
$skipped = 0

foreach ($file in $files) {
    $category = Get-FileCategory -Extension $file.Extension
    
    if ($Preview) {
        Write-Host "[PREVIEW] $($file.Name) -> $category" -ForegroundColor Cyan
        continue
    }
    
    if ($Copy) {
        $destPath = Join-Path $SourceDirectory $category
        if (-not (Test-Path $destPath)) {
            New-Item -Path $destPath -ItemType Directory -Force | Out-Null
        }
        Copy-Item -Path $file.FullName -Destination $destPath -Force
    } else {
        $destPath = Join-Path $SourceDirectory $category
        if (-not (Test-Path $destPath)) {
            New-Item -Path $destPath -ItemType Directory -Force | Out-Null
        }
        Move-Item -Path $file.FullName -Destination $destPath -Force
    }
    $moved++
}

Write-Host "`nProcessed $moved files" -ForegroundColor Green