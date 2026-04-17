# Exercise 01: Script Analysis
# Module 24: Script Analysis and Best Practices

Write-Host "=== Exercise 1: Script Analysis ===" -ForegroundColor Cyan

# Script analyzer
if (Get-Module -ListAvailable PSScriptAnalyzer) {
    Import-Module PSScriptAnalyzer
    Invoke-ScriptAnalyzer -Path $PSCommandPath -Severity Warning, Error
} else {
    Write-Host "Install PSScriptAnalyzer for analysis"
}

Write-Host "`nExercise complete!" -ForegroundColor Green