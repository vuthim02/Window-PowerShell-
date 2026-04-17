# Exercise 02: Script Rules
Write-Host "=== Exercise: Script Rules ===" -ForegroundColor Cyan

# Check available rules
Get-ScriptAnalyzerRule | Select-Object -First 10

Write-Host "`nExercise complete!" -ForegroundColor Green