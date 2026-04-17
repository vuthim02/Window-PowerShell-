# Solution: Security Principles
Write-Host "=== Solution: Security Principles ===" -ForegroundColor Green
$principal = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
$roles = @('Administrator', 'PowerUser', 'User')
foreach ($role in $roles) {
    $isInRole = $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::$role)
    Write-Host "$role`: $isInRole"
}
Write-Host "`nSolution complete!" -ForegroundColor Green