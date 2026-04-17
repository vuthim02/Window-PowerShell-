# Exercise 03: While and Do-While
# Module 7: Control Flow and Loops

Write-Host "=== Exercise 3: While/Do-While ===" -ForegroundColor Cyan

# While loop
$counter = 0
while ($counter -lt 3) {
    Write-Host "While: $counter"
    $counter++
}

# Do-While
$num = 0
do {
    Write-Host "Do-While: $num"
    $num++
} while ($num -lt 3)

# Do-Until
$val = 0
do {
    Write-Host "Do-Until: $val"
    $val++
} until ($val -ge 3)

Write-Host "`nExercise complete!" -ForegroundColor Green