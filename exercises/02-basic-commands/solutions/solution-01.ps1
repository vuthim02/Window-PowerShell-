# Solution: Basic Commands Exercise 1
# Module 2: Basic Commands

Write-Host "=== Solution: Basic Commands ===" -ForegroundColor Green

# Get processes
Get-Process | Select-Object -First 5 | Format-Table Id, ProcessName, CPU -AutoSize

# Get services
Get-Service | Select-Object -First 5 | Format-Table Status, Name, DisplayName -AutoSize

# Create and remove directory
$testPath = "$env:TEMP\PSExercise"
New-Item -Path $testPath -ItemType Directory -Force | Out-Null
Write-Host "Created: $testPath" -ForegroundColor Cyan
Remove-Item -Path $testPath -Force
Write-Host "Removed: $testPath" -ForegroundColor Cyan

Write-Host "`nSolution complete!" -ForegroundColor Green