# Solution: Export
Write-Host "=== Solution: Export ===" -ForegroundColor Green
$tempCsv = "$env:TEMP\test.csv"
Get-Process | Select-Object Name, Id, CPU | Export-Csv -Path $tempCsv -NoTypeInformation
Write-Host "CSV created"
Get-Content $tempCsv | Select-Object -First 3
$tempHtml = "$env:TEMP\test.html"
Get-Service | Select-Object Name, Status | ConvertTo-Html | Out-File $tempHtml
Write-Host "HTML created"
Remove-Item $tempCsv, $tempHtml
Write-Host "`nSolution complete!" -ForegroundColor Green