# Exercise 03: Exporting Pipeline Output
# Module 11: The Pipeline

Write-Host "=== Exercise 3: Export ===" -ForegroundColor Cyan

# Export to CSV
$tempCsv = "$env:TEMP\test.csv"
Get-Process | Select-Object Name, Id, CPU | Export-Csv -Path $tempCsv -NoTypeInformation
Write-Host "CSV created"
Get-Content $tempCsv | Select-Object -First 3

# Export to HTML
$tempHtml = "$env:TEMP\test.html"
Get-Service | Select-Object Name, Status | ConvertTo-Html | Out-File $tempHtml
Write-Host "HTML created"

Remove-Item $tempCsv, $tempHtml

Write-Host "`nExercise complete!" -ForegroundColor Green