# Solution: User Management
Write-Host "=== Solution: User ===" -ForegroundColor Green
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Host "User: $($currentUser.Name)"
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
Write-Host "Is Admin: $isAdmin"
Write-Host "`nSolution complete!" -ForegroundColor Green