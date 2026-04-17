# Exercise 02: Invoke-RestMethod
# Module 21: Working with APIs and Web

Write-Host "=== Exercise 2: REST API ===" -ForegroundColor Cyan

# Using Invoke-RestMethod
try {
    $result = Invoke-RestMethod -Uri "https://jsonplaceholder.typicode.com/posts/1" -UseBasicParsing
    Write-Host "Title: $($result.title)"
    Write-Host "UserId: $($result.userId)"
} catch {
    Write-Host "Request failed: $_"
}

Write-Host "`nExercise complete!" -ForegroundColor Green