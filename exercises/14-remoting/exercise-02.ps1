# Exercise 02: Invoke-Command
# Module 14: Remote Management

Write-Host "=== Exercise 2: Invoke-Command ===" -ForegroundColor Cyan

# Local invoke-command
Invoke-Command -ScriptBlock { Get-Date }
Invoke-Command -ScriptBlock { $PSVersionTable.PSVersion }

# Multiple commands
Invoke-Command -ScriptBlock {
    $proc = Get-Process -Name PowerShell*
    $svc = Get-Service
    Write-Host "Processes: $($proc.Count)"
    Write-Host "Services: $($svc.Count)"
}

Write-Host "`nExercise complete!" -ForegroundColor Green