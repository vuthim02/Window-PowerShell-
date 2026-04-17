# Solution: Script Analysis
Write-Host "=== Solution: Analysis ===" -ForegroundColor Green
if (Get-Module -ListAvailable PSScriptAnalyzer) {
    Import-Module PSScriptAnalyzer
    Invoke-ScriptAnalyzer -Path $PSCommandPath -Severity Warning, Error
} else { Write-Host "Install PSScriptAnalyzer" }
Write-Host "`nSolution complete!" -ForegroundColor Green