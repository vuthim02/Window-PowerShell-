# Exercise 01: Working with Objects
# Module 12: Working with Objects

Write-Host "=== Exercise 1: Objects ===" -ForegroundColor Cyan

# Create custom object
$obj = [PSCustomObject]@{
    Name = "John"
    Age = 30
    City = "NYC"
}
Write-Host "Custom Object: $obj"

# Add property
$obj | Add-Member -NotePropertyName Country -NotePropertyValue USA

# Get-Member
Get-Process | Get-Member -MemberType Properties | Select-Object -First 10

Write-Host "`nExercise complete!" -ForegroundColor Green