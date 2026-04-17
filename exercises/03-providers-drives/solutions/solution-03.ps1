# Solution: Custom Drives
# Module 3: Providers and Drives

Write-Host "=== Solution: Custom Drives ===" -ForegroundColor Green

# Create custom PSDrive
New-PSDrive -Name MyData -PSProvider FileSystem -Root $HOME\Documents -Force | Out-Null

# List drives
Get-PSDrive -PSProvider FileSystem | Select-Object -First 10 | Format-Table Name, Root -AutoSize

# Remove
Remove-PSDrive -Name MyData -Force

Write-Host "`nSolution complete!" -ForegroundColor Green