# Exercise 02: DSC Configuration
# Module 20: DSC

Write-Host "=== Exercise 2: DSC Configuration ===" -ForegroundColor Cyan

# Example DSC configuration
configuration ExampleConfig {
    Import-DscResource -ModuleName PSDesiredStateConfiguration
    
    Node localhost {
        File TestFile {
            DestinationPath = "C:\Test.txt"
            Ensure = "Present"
            Contents = "Hello DSC"
        }
    }
}

ExampleConfig -OutputPath "$env:TEMP\DSC"
Write-Host "Sample configuration created"

Write-Host "`nExercise complete!" -ForegroundColor Green