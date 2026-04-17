# Exercise 03: Creating a Simple Module
# Module 13: Modules and Snap-ins

Write-Host "=== Exercise 3: Simple Module ===" -ForegroundColor Cyan

# Create a simple function as module-like
function Get-Square {
    param([int]$Number)
    $Number * $Number
}

function Get-Cube {
    param([int]$Number)
    $Number * $Number * $Number
}

Get-Square -Number 5
Get-Cube -Number 3

Write-Host "`nExercise complete!" -ForegroundColor Green