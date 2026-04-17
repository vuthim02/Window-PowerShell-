# Exercise 02: Splatting Advanced
# Module 25: Advanced Scripting Patterns

Write-Host "=== Exercise 2: Partial Splatting ===" -ForegroundColor Cyan

# Using partial splatting
$commonParams = @{
    ErrorAction = "SilentlyContinue"
}

Get-Process @commonParams -Name PowerShell* | Select-Object -First 5
Get-Service @commonParams | Select-Object -First 5

Write-Host "`nExercise complete!" -ForegroundColor Green