<#
.SYNOPSIS
    Project 9: DSC Configuration

.DESCRIPTION
    Desired State Configuration to enforce system settings.
    
.FEATURES
    - Windows features
    - Services configuration
    - Registry settings
    - File content
    - Multiple node support

#>
$config = @{
    AllNodes = @(
        @{ NodeName = 'localhost'; PSDscAllowPlainTextPassword = $true }
    )
}

configuration DSCConfiguration {
    Import-DscResource -ModuleName PSDesiredStateConfiguration
    
    Node localhost {
        File TestDirectory {
            Type = 'Directory'
            DestinationPath = 'C:\DSC_Test'
            Ensure = 'Present'
        }
        
        File TestFile {
            DependsOn = '[File]TestDirectory'
            Type = 'File'
            DestinationPath = 'C:\DSC_Test\config.txt'
            Contents = "Configured at $(Get-Date)"
            Ensure = 'Present'
        }
        
        Registry RegistryExample {
            Ensure = 'Present'
            KeyPath = 'HKCU:\Software\DSC_Test'
            ValueName = 'Configured'
            ValueData = '1'
            ValueType = 'String'
        }
        
        Service ServiceExample {
            Name = 'WinDefend'
            State = 'Running'
            StartupType = 'Automatic'
        }
        
        WindowsFeature IISExample {
            Ensure = 'Present'
            Name = 'Web-Server'
            IncludeAllSubFeature = $false
        }
    }
}

Write-Host "Compiling DSC Configuration..." -ForegroundColor Cyan
DSCConfiguration -OutputPath "$env:TEMP\DSC"
Write-Host "Configuration compiled to: $env:TEMP\DSC" -ForegroundColor Green

Write-Host "`nApplying configuration..." -ForegroundColor Yellow
Start-DscConfiguration -Path "$env:TEMP\DSC" -Wait -Force -Verbose

Write-Host "`nDSC Configuration complete!" -ForegroundColor Green