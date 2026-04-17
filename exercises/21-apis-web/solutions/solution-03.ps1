# Solution: Web Headers
Write-Host "=== Solution: Headers ===" -ForegroundColor Green
$headers = @{"User-Agent" = "PowerShell/7.0"}
try {
    $response = Invoke-WebRequest -Uri "https://httpbin.org/headers" -Headers $headers -UseBasicParsing
    Write-Host "Status: $($response.StatusCode)"
} catch { Write-Host "Request failed" }
Write-Host "`nSolution complete!" -ForegroundColor Green