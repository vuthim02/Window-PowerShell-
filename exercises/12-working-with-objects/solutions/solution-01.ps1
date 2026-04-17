# Solution: Objects
Write-Host "=== Solution: Objects ===" -ForegroundColor Green
$obj = [PSCustomObject]@{Name="John"; Age=30; City="NYC"}
Write-Host "Object: $($obj | Format-List | Out-String)"
$obj | Add-Member -NotePropertyName Country -NotePropertyValue USA
Write-Host "Country: $($obj.Country)"
Get-Process | Get-Member -MemberType Properties | Select-Object -First 5
Write-Host "`nSolution complete!" -ForegroundColor Green