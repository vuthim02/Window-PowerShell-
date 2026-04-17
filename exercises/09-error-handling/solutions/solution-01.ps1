# Solution: Try/Catch
Write-Host "=== Solution: Try/Catch ===" -ForegroundColor Green
try { $result = 10 / 0 } catch { Write-Host "Caught: $_" }
try { Get-Item "C:\NonExistent" -ErrorAction Stop }
catch [System.IO.FileNotFoundException] { Write-Host "File not found" }
catch { Write-Host "Error: $_" }
Get-Item "C:\Windows" -ErrorAction SilentlyContinue
Write-Host "`nSolution complete!" -ForegroundColor Green