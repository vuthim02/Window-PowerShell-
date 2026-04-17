# Solution: DSC Configuration
Write-Host "=== Solution: DSC Config ===" -ForegroundColor Green
configuration ExampleConfig {
    Node localhost {
        File TestFile {
            DestinationPath = "C:\Test.txt"
            Ensure = "Present"
            Contents = "Hello DSC"
        }
    }
}
ExampleConfig -OutputPath "$env:TEMP\DSC"
Write-Host "Config created" -ForegroundColor Cyan
Write-Host "`nSolution complete!" -ForegroundColor Green