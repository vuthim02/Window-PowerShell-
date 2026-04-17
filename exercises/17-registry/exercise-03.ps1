# Exercise 03: Registry Search
# Module 17: Registry

Write-Host "=== Exercise 3: Registry Search ===" -ForegroundColor Cyan

# Simple registry test
Set-Location HKCU:

# Get-ChildItem -Path . -Recurse -ErrorAction SilentlyContinue | Select-Object -First 10

# Sample registry query
if (Test-Path "HKCU:\Software\Microsoft\Windows\CurrentVersion") {
    Write-Host "Run key exists"
    Get-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run" -ErrorAction SilentlyContinue | Get-Member -MemberType NoteProperty
}

Set-Location C:

Write-Host "`nExercise complete!" -ForegroundColor Green