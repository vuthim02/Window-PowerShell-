# Exercise 03: Custom Rules
Write-Host "=== Exercise: Custom Rules ===" -ForegroundColor Cyan

# Example custom rule
$rule = @{
    Name = "AvoidWriteHost"
    Severity = "Warning"
    ScriptBlock = { param($ast) $ast.Name -eq "Write-Host" }
}

Write-Host "Custom rules can be added via custom ruleset" -ForegroundColor Yellow

Write-Host "`nExercise complete!" -ForegroundColor Green