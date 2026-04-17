# Solution: Variables Exercise
# Module 3: Providers and Drives

Write-Host "=== Solution: Variables ===" -ForegroundColor Green

$name = "PowerShell"
$version = 7.0
$isAwesome = $true

Write-Host "Name: $name ($($name.GetType().Name))" -ForegroundColor Cyan
Write-Host "Version: $version ($($version.GetType().Name))" -ForegroundColor Cyan
Write-Host "IsAwesome: $isAwesome ($($isAwesome.GetType().Name))" -ForegroundColor Cyan

Write-Host "`nSolution complete!" -ForegroundColor Green