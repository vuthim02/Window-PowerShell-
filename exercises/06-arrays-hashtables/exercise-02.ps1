# Exercise 02: Hashtables
# Module 6: Arrays and Hashtables

Write-Host "=== Exercise 2: Hashtables ===" -ForegroundColor Cyan

# Creating hashtables
$person = @{
    Name = "John"
    Age = 30
    City = "New York"
}

Write-Host "Person: $person"
Write-Host "Name: $($person.Name)"
Write-Host "Age: $($person.Age)"

# Modifying hashtables
$person.Age = 31
$person["Country"] = "USA"

Write-Host "Modified Age: $($person.Age)"
Write-Host "Keys: $($person.Keys)"
Write-Host "Values: $($person.Values)"

Write-Host "`nExercise complete!" -ForegroundColor Green