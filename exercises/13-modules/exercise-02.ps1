# Exercise 02: PSModulePath
# Module 13: Modules and Snap-ins

Write-Host "=== Exercise 2: PSModulePath ===" -ForegroundColor Cyan

$PSModulePath -split ';'

Get-ChildItem $env:PSModulePath -Directory | Select-Object -First 10

Write-Host "`nExercise complete!" -ForegroundColor Green