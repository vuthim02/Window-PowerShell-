# Exercise 02: Writing Tests
Write-Host "=== Exercise: Write Tests ===" -ForegroundColor Cyan

# Basic Pester test structure (syntax)
Describe "Sample Test" {
    It "Test example" {
        $true | Should -Be $true
    }
}

Write-Host "`nExercise complete!" -ForegroundColor Green