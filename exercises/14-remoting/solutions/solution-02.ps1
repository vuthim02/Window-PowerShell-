# Solution: Invoke-Command
Write-Host "=== Solution: Invoke-Command ===" -ForegroundColor Green
Invoke-Command -ScriptBlock { Get-Date }
Invoke-Command -ScriptBlock { $PSVersionTable.PSVersion }
Invoke-Command -ScriptBlock {
    Write-Host "Processes: $((Get-Process).Count)"
    Write-Host "Services: $((Get-Service).Count)"
}
Write-Host "`nSolution complete!" -ForegroundColor Green