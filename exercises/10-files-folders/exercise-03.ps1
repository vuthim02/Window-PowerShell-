# Exercise 03: File Attributes
# Module 10: Working with Files and Folders

Write-Host "=== Exercise 3: File Attributes ===" -ForegroundColor Cyan

# Get file info
$file = Get-Item $PSCommandPath
Write-Host "Name: $($file.Name)"
Write-Host "Size: $($file.Length)"
Write-Host "Created: $($file.CreationTime)"
Write-Host "Modified: $($file.LastWriteTime)"
Write-Host "Attributes: $($file.Attributes)"

# Copy/Move operations
$source = $PSCommandPath
$dest = "$env:TEMP\copy_test.ps1"
Copy-Item -Path $source -Destination $dest -Force
Write-Host "Copied to: $dest"
Remove-Item -Path $dest

Write-Host "`nExercise complete!" -ForegroundColor Green