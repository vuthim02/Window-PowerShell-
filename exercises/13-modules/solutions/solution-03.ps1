# Solution: Simple Module
Write-Host "=== Solution: Simple Module ===" -ForegroundColor Green
function Get-Square { param([int]$Number) $Number * $Number }
function Get-Cube { param([int]$Number) $Number * $Number * $Number }
Write-Host "5^2 = $(Get-Square -Number 5)"
Write-Host "3^3 = $(Get-Cube -Number 3)"
Write-Host "`nSolution complete!" -ForegroundColor Green