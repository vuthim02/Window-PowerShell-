# Solution: Scripts
Write-Host "=== Solution: Scripts ===" -ForegroundColor Green
$Name = "User"; $Count = 3
for ($i = 1; $i -le $Count; $i++) {
    Write-Host "Hello, $Name! (Attempt $i)"
}
Write-Host "`nSolution complete!" -ForegroundColor Green