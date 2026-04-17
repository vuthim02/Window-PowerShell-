# Solution: Web Requests
Write-Host "=== Solution: Web Requests ===" -ForegroundColor Green
try {
    $response = Invoke-WebRequest -Uri "https://httpbin.org/get" -UseBasicParsing
    Write-Host "Status: $($response.StatusCode)"
} catch { Write-Host "Request failed" }
Write-Host "`nSolution complete!" -ForegroundColor Green