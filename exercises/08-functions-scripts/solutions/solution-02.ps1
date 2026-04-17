# Solution: Advanced Functions
Write-Host "=== Solution: Advanced Functions ===" -ForegroundColor Green
function Set-MaxValue {
    param([ValidateRange(1, 100)][int]$Value)
    Write-Host "Valid value: $Value"
}
Set-MaxValue -Value 50
function Get-FullName {
    param([Parameter(Mandatory)][string]$FirstName,
          [Parameter(Mandatory)][string]$LastName,
          [string]$Prefix = "")
    if ($Prefix) { return "$Prefix $FirstName $LastName" }
    return "$FirstName $LastName"
}
Write-Host (Get-FullName -FirstName "John" -LastName "Doe")
Write-Host "`nSolution complete!" -ForegroundColor Green