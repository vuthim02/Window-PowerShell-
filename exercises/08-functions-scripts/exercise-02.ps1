# Exercise 02: Advanced Functions
# Module 8: Functions and Scripts

Write-Host "=== Exercise 2: Advanced Functions ===" -ForegroundColor Cyan

# Function with validation
function Set-MaxValue {
    param(
        [ValidateRange(1, 100)]
        [int]$Value
    )
    Write-Host "Valid value: $Value"
}

Set-MaxValue -Value 50

# Function with multiple parameters
function Get-FullName {
    param(
        [Parameter(Mandatory)]
        [string]$FirstName,
        [Parameter(Mandatory)]
        [string]$LastName,
        [string]$Prefix = ""
    )
    if ($Prefix) {
        return "$Prefix $FirstName $LastName"
    }
    return "$FirstName $LastName"
}

Write-Host (Get-FullName -FirstName "John" -LastName "Doe")

Write-Host "`nExercise complete!" -ForegroundColor Green