# Exercise 01: If/Else Statements
# Module 7: Control Flow and Loops

Write-Host "=== Exercise 1: If/Else ===" -ForegroundColor Cyan

# Simple if/else
$number = 10

if ($number -gt 0) {
    Write-Host "Positive"
} elseif ($number -lt 0) {
    Write-Host "Negative"
} else {
    Write-Host "Zero"
}

# Using switch
$day = 3
switch ($day) {
    1 { Write-Host "Monday" }
    2 { Write-Host "Tuesday" }
    3 { Write-Host "Wednesday" }
    4 { Write-Host "Thursday" }
    5 { Write-Host "Friday" }
    default { Write-Host "Weekend" }
}

Write-Host "`nExercise complete!" -ForegroundColor Green