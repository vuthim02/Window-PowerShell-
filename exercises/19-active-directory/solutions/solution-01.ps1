# Solution: AD Basics
Write-Host "=== Solution: AD ===" -ForegroundColor Green
if (Get-Module -ListAvailable ActiveDirectory) {
    Import-Module ActiveDirectory
    # Get-ADDomain
    Write-Host "AD Module loaded"
} else {
    Write-Host "AD module not available"
}
Write-Host "`nSolution complete!" -ForegroundColor Green