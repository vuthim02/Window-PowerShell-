# Solution: File Attributes
Write-Host "=== Solution: File Attributes ===" -ForegroundColor Green
$file = Get-Item $PSCommandPath
Write-Host "Name: $($file.Name)"
Write-Host "Size: $($file.Length)"
Write-Host "Created: $($file.CreationTime)"
Write-Host "Modified: $($file.LastWriteTime)"
Write-Host "Attributes: $($file.Attributes)"
$dest = "$env:TEMP\test_copy.ps1"
Copy-Item -Path $PSCommandPath -Destination $dest -Force
Remove-Item -Path $dest
Write-Host "`nSolution complete!" -ForegroundColor Green