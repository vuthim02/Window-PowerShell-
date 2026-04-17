# Exercise 02: For and ForEach Loops
# Module 7: Control Flow and Loops

Write-Host "=== Exercise 2: For/ForEach Loops ===" -ForegroundColor Cyan

# For loop
for ($i = 1; $i -le 5; $i++) {
    Write-Host "For: $i"
}

# ForEach-Object
1..5 | ForEach-Object {
    Write-Host "ForEach: $_"
}

# ForEach keyword
$items = @("apple", "banana", "cherry")
foreach ($item in $items) {
    Write-Host "Item: $item"
}

Write-Host "`nExercise complete!" -ForegroundColor Green