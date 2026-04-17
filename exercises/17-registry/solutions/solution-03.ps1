# Solution: Registry Search
Write-Host "=== Solution: Registry Search ===" -ForegroundColor Green
Set-Location HKCU:
if (Test-Path "HKCU:\Software\Microsoft\Windows\CurrentVersion") {
    Write-Host "Run key exists"
}
Set-Location C:
Write-Host "`nSolution complete!" -ForegroundColor Green