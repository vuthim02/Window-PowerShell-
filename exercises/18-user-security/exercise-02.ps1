# Exercise 02: Security Principles
# Module 18: User Management and Security

Write-Host "=== Exercise 2: Security Principles ===" -ForegroundColor Cyan

# Built-in roles
[enum]::GetNames([Security.Principal.WindowsBuiltInRole])

# Check roles
$principal = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
$roles = @('Administrator', 'PowerUser', 'User', 'Guest')
foreach ($role in $roles) {
    $isInRole = $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::$role)
    Write-Host "$role`: $isInRole"
}

Write-Host "`nExercise complete!" -ForegroundColor Green