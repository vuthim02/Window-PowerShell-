# Exercise 01: Basic Functions
# Module 8: Functions and Scripts

Write-Host "=== Exercise 1: Functions ===" -ForegroundColor Cyan

# Simple function
function Get-Greeting {
    param(
        [string]$Name = "World"
    )
    "Hello, $Name!"
}

# Call function
Write-Host (Get-Greeting)
Write-Host (Get-Greeting -Name "PowerShell")

# Function with return
function Add-Numbers {
    param(
        [int]$A,
        [int]$B
    )
    return $A + $B
}

$result = Add-Numbers -A 5 -B 3
Write-Host "5 + 3 = $result"

Write-Host "`nExercise complete!" -ForegroundColor Green