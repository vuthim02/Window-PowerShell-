# Solution: Pester
Write-Host "=== Solution: Pester ===" -ForegroundColor Green
if (Get-Module -ListAvailable Pester) {
    Import-Module Pester -MinimumVersion 5.0 -ErrorAction SilentlyContinue
    Get-Module Pester | Select-Object Version
} else { Write-Host "Install: Install-Module Pester -Force" }
Write-Host "`nSolution complete!" -ForegroundColor Green