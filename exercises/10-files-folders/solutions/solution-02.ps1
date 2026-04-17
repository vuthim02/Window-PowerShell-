# Solution: Paths
Write-Host "=== Solution: Paths ===" -ForegroundColor Green
$path = Join-Path "C:\Temp" "File.txt"
Write-Host "Joined: $path"
Write-Host "Leaf: $(Split-Path $path -Leaf)"
Write-Host "Parent: $(Split-Path $path -Parent)"
Write-Host "Exists: $(Test-Path 'C:\Windows')"
Write-Host "Resolved: $(Resolve-Path $env:WINDIR)"
Get-ChildItem $HOME -File | Select-Object -First 5
Write-Host "`nSolution complete!" -ForegroundColor Green