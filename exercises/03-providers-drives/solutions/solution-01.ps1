# Solution: Exercise 1 - Providers and Drives
# Module 3: Providers and Drives

Write-Host "=== Solution: Providers and Drives ===" -ForegroundColor Green

Get-PSProvider | Format-Table Name, Capabilities -AutoSize
Get-PSDrive | Format-Table Name, Used, Free, Provider -AutoSize

Set-Location HKCU:
Get-ChildItem | Select-Object -First 5
Set-Location C:

Write-Host "`nSolution complete!" -ForegroundColor Green