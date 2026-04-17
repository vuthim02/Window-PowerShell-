# Solution: GitHub Actions
Write-Host "=== Solution: GitHub Actions ===" -ForegroundColor Green
$workflow = @"
name: CI
on: [push]
jobs:
  build:
    runs-on: windows-latest
    steps:
      - uses: actions/checkout@v2
      - run: pwsh -File test.ps1
"@
Write-Host "Example workflow: $workflow" -ForegroundColor Cyan
Write-Host "`nSolution complete!" -ForegroundColor Green