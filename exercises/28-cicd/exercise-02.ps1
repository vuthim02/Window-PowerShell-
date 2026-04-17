# Exercise 02: GitHub Actions
# Module 28: CI/CD and DevOps

Write-Host "=== Exercise 2: GitHub Actions ===" -ForegroundColor Cyan

# Example workflow (pseudo)
$workflow = @"
name: PowerShell CI

on: [push, pull_request]

jobs:
  build:
    runs-on: windows-latest
    steps:
      - uses: actions/checkout@v2
      - name: Run tests
        run: pwsh -File test.ps1
"@

Write-Host "Example workflow created"
Write-Host "`nNote: Requires GitHub repository setup" -ForegroundColor Yellow

Write-Host "`nExercise complete!" -ForegroundColor Green