# Solution: Terminal
Write-Host "=== Solution: Custom Prompt ===" -ForegroundColor Green
function prompt { $path = Get-Location; Write-Host "$PWD> " -NoNewline; " " }
Write-Host "Prompt function example shown"
Write-Host "`nSolution complete!" -ForegroundColor Green