# Exercise 03: Advanced Error Handling
# Module 9: Error Handling and Debugging

Write-Host "=== Exercise 3: Advanced Error Handling ===" -ForegroundColor Cyan

# Using throw
function Test-Throw {
    param([bool]$ShouldThrow)
    if ($ShouldThrow) {
        throw "This is an intentional error"
    }
    return "Success"
}

try {
    Test-Throw -ShouldThrow $true
} catch {
    Write-Host "Caught: $($_.Exception.Message)"
}

# $Error variable
Write-Host "`nError count: $($Error.Count)"

# $LASTEXITCODE
Write-Host "Last exit code: $LASTEXITCODE"

Write-Host "`nExercise complete!" -ForegroundColor Green