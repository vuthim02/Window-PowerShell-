# Exercise 02: Working with Paths
# Module 10: Working with Files and Folders

Write-Host "=== Exercise 2: Paths ===" -ForegroundColor Cyan

# Join-Path
$path = Join-Path "C:\Temp" "File.txt"
Write-Host "Joined: $path"

# Split-Path
Write-Host "Leaf: $(Split-Path $path -Leaf)"
Write-Host "Parent: $(Split-Path $path -Parent)"

# Test-Path
Write-Host "Exists: $(Test-Path 'C:\Windows')"

# Resolve-Path
Write-Host "Resolved: $(Resolve-Path $env:WINDIR)"

# Get-ChildItem with filters
$docs = Get-ChildItem $HOME\Documents -File | Select-Object -First 5
Write-Host "Files: $($docs.Count)"

Write-Host "`nExercise complete!" -ForegroundColor Green