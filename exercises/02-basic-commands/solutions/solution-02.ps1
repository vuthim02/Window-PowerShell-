# Solution: Aliases Exercise 2
# Module 2: Basic Commands

Write-Host "=== Solution: Aliases ===" -ForegroundColor Green

# All aliases
Get-Alias | Select-Object -First 10 | Format-Table Name, DisplayName -AutoSize

# Aliases for Get-ChildItem
Get-Alias -Definition Get-ChildItem | Format-Table Name, DisplayName -AutoSize

# Common aliases
Write-Host "`nCommon Aliases:" -ForegroundColor Cyan
Write-Host "dir: $(Get-Alias dir -ErrorAction SilentlyContinue)"
Write-Host "cd: $(Get-Alias cd -ErrorAction SilentlyContinue)"
Write-Host "pwd: $(Get-Alias pwd -ErrorAction SilentlyContinue)"

Write-Host "`nSolution complete!" -ForegroundColor Green