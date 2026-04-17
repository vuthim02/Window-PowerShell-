# Exercise 01: Verb-Noun Cmdlet Practice
# Module 2: Basic Commands and Cmdlets

Write-Host "=== Exercise 1: Verb-Noun Cmdlets ===" -ForegroundColor Cyan

# Task 1: Use Get commands to retrieve information
Write-Host "`nTask 1: Get-Process and Get-Service" -ForegroundColor Yellow
$processes = Get-Process | Select-Object -First 5
$processes | Format-Table Id, ProcessName, CPU -AutoSize

$services = Get-Service | Select-Object -First 5
$services | Format-Table Status, Name, DisplayName -AutoSize

# Task 2: Use New to create something
Write-Host "`nTask 2: Create a test directory" -ForegroundColor Yellow
$testPath = "$env:TEMP\PSExercise_$(Get-Date -Format 'yyyyMMddHHmmss')"
New-Item -Path $testPath -ItemType Directory
Write-Host "Created: $testPath"

# Task 3: Use Remove to delete something
Write-Host "`nTask 3: Remove the test directory" -ForegroundColor Yellow
Remove-Item -Path $testPath -Force
Write-Host "Removed: $testPath"

# Task 4: Use Set commands
Write-Host "`nTask 4: Set-Location demonstration" -ForegroundColor Yellow
$originalLocation = Get-Location
Write-Host "Current location: $originalLocation"

Write-Host "`nExercise complete!" -ForegroundColor Green