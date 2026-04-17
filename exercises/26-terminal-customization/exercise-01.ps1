# Exercise 01: Terminal Customization
# Module 26: Terminal Customization

Write-Host "=== Exercise 1: Terminal Customization ===" -ForegroundColor Cyan

# Custom prompt function
function prompt {
    $location = Get-Location
    $user = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
    Write-Host "$user@$location" -NoNewline -ForegroundColor Green
    Write-Host " >" -NoNewline -ForegroundColor White
    return " "
}

Write-Host "Prompt set to custom format" -ForegroundColor Cyan
Write-Host "Current prompt function:"
${function:prompt}

Write-Host "`nExercise complete!" -ForegroundColor Green