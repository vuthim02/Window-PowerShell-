# Solution: Hashtables
Write-Host "=== Solution: Hashtables ===" -ForegroundColor Green
$person = @{Name = "John"; Age = 30; City = "New York"}
Write-Host "Person: $person"
Write-Host "Name: $($person.Name)"
Write-Host "Age: $($person.Age)"
$person.Age = 31
$person["Country"] = "USA"
Write-Host "Modified Age: $($person.Age)"
Write-Host "Keys: $($person.Keys)"
Write-Host "Values: $($person.Values)"
Write-Host "`nSolution complete!" -ForegroundColor Green