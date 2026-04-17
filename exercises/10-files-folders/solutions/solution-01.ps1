# Solution: File Operations
Write-Host "=== Solution: File Operations ===" -ForegroundColor Green
$testDir = "$env:TEMP\PSExercise_$(Get-Date -Format 'yyyyMMddHHmmss')"
New-Item -Path $testDir -ItemType Directory -Force | Out-Null
$testFile = Join-Path $testDir "test.txt"
Set-Content -Path $testFile -Value "Hello, PowerShell!"
$content = Get-Content -Path $testFile
Write-Host "Content: $content"
Add-Content -Path $testFile -Value "New line"
Remove-Item -Path $testDir -Recurse -Force
Write-Host "`nSolution complete!" -ForegroundColor Green