# Solution: REST
Write-Host "=== Solution: REST ===" -ForegroundColor Green
try {
    $result = Invoke-RestMethod -Uri "https://jsonplaceholder.typicode.com/posts/1" -UseBasicParsing
    Write-Host "Title: $($result.title)"
} catch { Write-Host "Request failed" }
Write-Host "`nSolution complete!" -ForegroundColor Green