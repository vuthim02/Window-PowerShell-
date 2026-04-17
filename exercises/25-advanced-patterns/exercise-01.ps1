# Exercise 01: Advanced Patterns
# Module 25: Advanced Scripting Patterns

Write-Host "=== Exercise 1: Splatting ===" -ForegroundColor Cyan

# Using splatting
$params = @{
    Name = "*PowerShell*"
    ErrorAction = "SilentlyContinue"
}
Get-Process @params | Select-Object -First 5

Write-Host "`nExercise complete!" -ForegroundColor Green