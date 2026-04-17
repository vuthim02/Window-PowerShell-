# Exercise 03: Writing Scripts
# Module 8: Functions and Scripts

Write-Host "=== Exercise 3: Scripts ===" -ForegroundColor Cyan

# Script parameters
param(
    [string]$Name = "User",
    [int]$Count = 3
)

# Script block
for ($i = 1; $i -le $Count; $i++) {
    Write-Host "Hello, $Name! (Attempt $i)"
}

Write-Host "`nExercise complete!" -ForegroundColor Green