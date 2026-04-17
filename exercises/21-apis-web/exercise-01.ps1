# Exercise 01: Web Requests
# Module 21: Working with APIs and Web

Write-Host "=== Exercise 1: Web Requests ===" -ForegroundColor Cyan

# Invoke-WebRequest
try {
    $response = Invoke-WebRequest -Uri "https://httpbin.org/get" -UseBasicParsing
    Write-Host "Status: $($response.StatusCode)"
    Write-Host "Content length: $($response.Content.Length)"
} catch {
    Write-Host "Request failed: $_"
}

Write-Host "`nExercise complete!" -ForegroundColor Green