# Solution: Workflows
Write-Host "=== Solution: Workflows ===" -ForegroundColor Green
workflow Test-Workflow {
    $total = InlineScript { (Get-Process).Count }
    $total
}
Write-Host "Workflow uses InlineScript" -ForegroundColor Yellow
Write-Host "`nSolution complete!" -ForegroundColor Green