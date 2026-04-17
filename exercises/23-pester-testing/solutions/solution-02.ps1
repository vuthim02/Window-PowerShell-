# Solution: Pester
Write-Host "=== Solution: Pester ===" -ForegroundColor Green
Describe "Sample" { It "Works" { $true | Should -Be $true } }
Write-Host "`nSolution complete!" -ForegroundColor Green