# Solution: Debugging
Write-Host "=== Solution: Debugging ===" -ForegroundColor Green
$DebugPreference = "Continue"
Write-Debug "Debug message"
Write-Verbose "Verbose message"
Write-Warning "Warning message"
Write-Error "Error message"
$Error.Count
Write-Host "`nSolution complete!" -ForegroundColor Green