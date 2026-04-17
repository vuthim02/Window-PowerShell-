# Exercise 03: Terminal Colors
Write-Host "=== Exercise: Colors ===" -ForegroundColor Cyan

# All color names
$colors = @([System.ConsoleColor].GetEnumValues())
Write-Host "Available colors: $($colors -join ', ')"

# Custom prompt with color
function prompt {
    $user = $env:USERNAME
    $path = (Get-Location).Path.Split('\')[-1]
    Write-Host "$user@$path" -NoNewline -ForegroundColor Green
    Write-Host " $ " -NoNewline -ForegroundColor White
    return ""
}

Write-Host "Exercise complete!" -ForegroundColor Green