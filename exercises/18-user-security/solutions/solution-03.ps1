# Solution: Secure Strings
Write-Host "=== Solution: Secure Strings ===" -ForegroundColor Green
$secure = ConvertTo-SecureString "MyPassword123" -AsPlainText -Force
Write-Host "Type: $($secure.GetType().Name)"
Write-Host "Use credentials for secure operations" -ForegroundColor Yellow
Write-Host "`nSolution complete!" -ForegroundColor Green