# Exercise 03: Web Headers
# Module 21: Working with APIs and Web

Write-Host "=== Exercise 3: Web Headers ===" -ForegroundColor Cyan

# Headers
$headers = @{
    "User-Agent" = "PowerShell/7.0"
    "Accept" = "application/json"
}

try {
    $response = Invoke-WebRequest -Uri "https://httpbin.org/headers" -Headers $headers -UseBasicParsing
    Write-Host "Status: $($response.StatusCode)"
} catch {
    Write-Host "Request failed: $_"
}

Write-Host "`nExercise complete!" -ForegroundColor Green