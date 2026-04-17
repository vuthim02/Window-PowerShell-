# Exercise 01: Error Handling
# Module 9: Error Handling and Debugging

Write-Host "=== Exercise 1: Try/Catch ===" -ForegroundColor Cyan

# Basic try/catch
try {
    $result = 10 / 0
} catch {
    Write-Host "Caught error: $_"
}

# Try with specific error
try {
    Get-Item "C:\NonExistent\File.txt" -ErrorAction Stop
} catch [System.IO.FileNotFoundException] {
    Write-Host "File not found"
} catch {
    Write-Host "Other error: $_"
}

# Using -ErrorAction
Write-Host "`nUsing ErrorAction:" -ForegroundColor Yellow
Get-Item "C:\NonExistent" -ErrorAction SilentlyContinue

Write-Host "`nExercise complete!" -ForegroundColor Green