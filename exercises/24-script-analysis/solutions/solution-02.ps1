# Solution: Rules
Write-Host "=== Solution: Rules ===" -ForegroundColor Green
Get-ScriptAnalyzerRule | Select-Object -First 10
Write-Host "`nSolution complete!" -ForegroundColor Green