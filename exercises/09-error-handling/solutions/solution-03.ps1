# Solution: Advanced Error
Write-Host "=== Solution: Advanced Error ===" -ForegroundColor Green
function Test-Throw { param([bool]$ShouldThrow) if ($ShouldThrow) { throw "Error" } return "OK" }
try { Test-Throw -ShouldThrow $true } catch { Write-Host "Caught: $($_.Exception.Message)" }
Write-Host "Error count: $($Error.Count)"
Write-Host "Last exit code: $LASTEXITCODE"
Write-Host "`nSolution complete!" -ForegroundColor Green