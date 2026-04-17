# Exercise 03: Workflows
# Module 22: Automation and Job Management

Write-Host "=== Exercise 3: Workflows ===" -ForegroundColor Cyan

# Simple inline workflow example
workflow Test-Workflow {
    $total = 0
    $Computers = @('localhost', 'localhost')
    foreach -Parallel ($comp in $Computers) {
        $proc = InlineScript { Get-Process | Measure-Object | Select-Object -ExpandProperty Count }
        $total += $proc
    }
    $total
}

# Note: Workflows require PS 3.0+
Write-Host "`nNote: InlineScript used for cross-machine activities" -ForegroundColor Yellow

Write-Host "`nExercise complete!" -ForegroundColor Green