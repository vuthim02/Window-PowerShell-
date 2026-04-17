# Exercise 01: File Operations
# Module 10: Working with Files and Folders

Write-Host "=== Exercise 1: File Operations ===" -ForegroundColor Cyan

# Create directory
$testDir = "$env:TEMP\PSExercise_$(Get-Date -Format 'yyyyMMddHHmmss')"
New-Item -Path $testDir -ItemType Directory -Force

# Create file
$testFile = Join-Path $testDir "test.txt"
Set-Content -Path $testFile -Value "Hello, PowerShell!"

# Read file
$content = Get-Content -Path $testFile
Write-Host "Content: $content"

# Append content
Add-Content -Path $testFile -Value "New line"

# Clean up
Remove-Item -Path $testDir -Recurse -Force

Write-Host "`nExercise complete!" -ForegroundColor Green