# Solution: Remote Sessions
Write-Host "=== Solution: Remoting ===" -ForegroundColor Green
Test-WSMan -ComputerName localhost
Get-PSSessionConfiguration | Select-Object Name, Permission
Write-Host "`nSolution complete!" -ForegroundColor Green