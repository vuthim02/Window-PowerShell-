# Module 20: Desired State Configuration (DSC)

## Learning Objectives
By the end of this module, you will:
- Understand DSC concepts and architecture
- Write DSC configurations
- Use DSC resources
- Apply configurations locally and remotely
- Work with DSC in Azure
- Debug DSC issues

## Table of Contents
1. [Introduction to DSC](#1-introduction-to-dsc)
2. [DSC Architecture](#2-dsc-architecture)
3. [DSC Resources](#3-dsc-resources)
4. [Writing Configurations](#4-writing-configurations)
5. [Applying Configurations](#5-applying-configurations)
6. [DSC in Azure](#6-dsc-in-azure)
7. [Troubleshooting](#7-troubleshooting)
8. [Exercises](#exercises)

---

## 1. Introduction to DSC

### What is Desired State Configuration?

DSC is a management platform in PowerShell that enables you to manage your IT and development infrastructure with configuration as code.

### Key Benefits

| Benefit | Description |
|---------|-------------|
| Declarative | Specify "what" not "how" |
| Idempotent | Same config can be applied repeatedly |
| Automated | No manual intervention needed |
| Consistent | Ensures uniform configurations |
| Auditable | Tracks configuration drift |

### DSC Versions

| Version | PowerShell | Platform | Notes |
|---------|------------|----------|-------|
| DSC 1.1 | 5.1 | Windows | Legacy |
| DSC 2.0 | 7.0+ | Cross-platform | Module-based |
| DSC 3.0 | 7.0+ | Cross-platform | Standalone CLI |

---

## 2. DSC Architecture

### Components

```
Configuration -> MOF Document -> Local Configuration Manager (LCM)
```

### Local Configuration Manager (LCM)

LCM is the engine that runs on target nodes:

```powershell
# Get LCM configuration
Get-DscLocalConfigurationManager

# LCM settings include:
# - RefreshMode (Push, Pull, Disabled)
# - ConfigurationMode (ApplyOnly, ApplyAndMonitor, ApplyAndAutoCorrect)
# - RefreshFrequencyMins
# - ConfigurationModeFrequencyMins
```

### Configuration Modes

| Mode | Behavior |
|------|----------|
| ApplyOnly | Applies config once, no monitoring |
| ApplyAndMonitor | Applies and reports drift |
| ApplyAndAutoCorrect | Applies, monitors, and fixes |

### Refresh Modes

| Mode | Description |
|------|-------------|
| Push | Admin pushes config via Start-DscConfiguration |
| Pull | Clients poll server for configuration |
| Disabled | DSC is turned off |

---

## 3. DSC Resources

### Built-in Resources

```powershell
# List available resources
Get-DscResource

# Get resource details
Get-DscResource -Name File

# Find resources by module
Get-DscResource -ModuleName PSDesiredStateConfiguration
```

### Common Resources

| Resource | Purpose |
|----------|---------|
| File | Manage files and directories |
| Archive | Unzip archives |
| Environment | Manage environment variables |
| Group | Manage local groups |
| Package | Install packages |
| Registry | Manage registry keys |
| Script | Run custom scripts |
| Service | Manage Windows services |
| User | Manage local users |
| WindowsFeature | Install Windows roles/features |

### Resource Properties

```powershell
# Get resource properties
(Get-DscResource -Name File).Properties

# Example: File resource properties
# - DestinationPath
# - Contents
# - Ensure
# - Type
# - Force
# - MatchSource
```

---

## 4. Writing Configurations

### Basic Configuration

```powershell
Configuration MyFirstConfig {
    Node 'localhost' {
        File TestDirectory {
            DestinationPath = 'C:\TestDir'
            Ensure = 'Present'
            Type = 'Directory'
        }
    }
}

# Generate MOF
MyFirstConfig -OutputPath C:\DSC\Config

# Apply configuration
Start-DscConfiguration -Path C:\DSC\Config -Wait -Verbose
```

### Configuration with Parameters

```powershell
Configuration WebServerConfig {
    param(
        [Parameter(Mandatory)]
        [string]$ComputerName,
        
        [Parameter(Mandatory)]
        [string]$WebsiteName,
        
        [string]$Port = '80'
    )
    
    Node $ComputerName {
        WindowsFeature IIS {
            Name = 'Web-Server'
            Ensure = 'Present'
        }
        
        File WebsiteFiles {
            DestinationPath = "C:\inetpub\$WebsiteName"
            Ensure = 'Present'
            Type = 'Directory'
            Force = $true
        }
    }
}

# Use configuration
WebServerConfig -ComputerName 'WebServer01' -WebsiteName 'MySite' -OutputPath C:\DSC\WebServer
```

### Multiple Nodes

```powershell
Configuration MultiNodeConfig {
    Node 'Server01', 'Server02', 'Server03' {
        File CommonDirectory {
            DestinationPath = 'C:\Shared'
            Ensure = 'Present'
            Type = 'Directory'
        }
        
        Environment PathSetting {
            Name = 'APP_PATH'
            Value = 'C:\Shared\App'
            Ensure = 'Present'
        }
    }
}

MultiNodeConfig -OutputPath C:\DSC\MultiNode
```

### Node Configuration with Different Settings

```powershell
Configuration EnvironmentConfig {
    
    Node WebServer {
        WindowsFeature IIS {
            Name = 'Web-Server'
            Ensure = 'Present'
        }
    }
    
    Node DatabaseServer {
        WindowsFeature SqlServer {
            Name = 'SQL Server'
            Ensure = 'Present'
        }
    }
    
    Node @('Server01', 'Server02') {
        File CommonTools {
            DestinationPath = 'C:\Tools'
            Ensure = 'Present'
            Type = 'Directory'
        }
    }
}

EnvironmentConfig -OutputPath C:\DSC\Environment
```

### Using ConfigurationData

```powershell
# Configuration data (can be in separate file)
$ConfigData = @{
    AllNodes = @(
        @{
            NodeName = '*'
            Environment = 'Production'
        }
        @{
            NodeName = 'Web01'
            Role = 'WebServer'
            IPAddress = '192.168.1.10'
        }
        @{
            NodeName = 'DB01'
            Role = 'Database'
            IPAddress = '192.168.1.20'
        }
    )
}

Configuration DataConfig {
    param(
        [Parameter(Mandatory)]
        [hashtable]$ConfigData
    )
    
    Node $ConfigData.AllNodes.NodeName {
        File CommonDirectory {
            DestinationPath = 'C:\App'
            Ensure = 'Present'
            Type = 'Directory'
        }
        
        # Use node-specific data
        Environment EnvironmentName {
            Name = 'ENVIRONMENT'
            Value = $Node.Environment
            Ensure = 'Present'
        }
    }
}

DataConfig -ConfigData $ConfigData -OutputPath C:\DSC\DataConfig
```

---

## 5. Applying Configurations

### Push Mode

```powershell
# Apply to local computer
Start-DscConfiguration -Path C:\DSC\Config -Wait -Verbose

# Apply to remote computer
Start-DscConfiguration -ComputerName 'Server01' -Path C:\DSC\Config -Wait -Verbose

# Use -WhatIf
Start-DscConfiguration -Path C:\DSC\Config -WhatIf

# Use -Force
Start-DscConfiguration -Path C:\DSC\Config -Force -Wait

# With credentials
$cred = Get-Credential
Start-DscConfiguration -ComputerName 'Server01' -Path C:\DSC\Config -Credential $cred -Wait
```

### Pull Mode

#### Setting Up Pull Server

```powershell
# Install DSC Pull Server feature
WindowsFeature DSCServiceFeature {
    Name = 'DSC-Service'
    Ensure = 'Present'
}

# Create DSC Pull Server database directory
File DSCPullServerDB {
    DestinationPath = 'C:\DSCPullServer\DB'
    Ensure = 'Directory'
    Type = 'Directory'
}
```

#### Configuring Pull Client

```powershell
# Configure LCM for pull
[DSCLocalConfigurationManager()]
Configuration PullClientConfig {
    Node 'PullClient01' {
        Settings {
            RefreshMode = 'Pull'
            RefreshFrequencyMins = 30
            ConfigurationModeFrequencyMins = 15
            RebootNodeIfNeeded = $true
        }
        
        ConfigurationRepositoryShare WebPullServer {
            SourcePath = '\\PullServer\DSC'
        }
        
        ReportServer WebReportServer {
            ServerURL = 'http://PullServer:8080/PSDSCPullServer/PSDSCPullServer.svc'
        }
    }
}
```

### Checking Configuration Status

```powershell
# Get current configuration
Get-DscConfiguration

# Get configuration status
Get-DscConfigurationStatus

# Get applied configuration document
Get-DscLocalConfigurationManager

# Test configuration
Test-DscConfiguration

# Get configuration drift
Get-DscConfiguration | Compare-DscConfiguration -ReferenceConfig C:\DSC\Current -Detailed
```

### Removing Configuration

```powershell
# Remove current configuration
Remove-DscConfigurationDocument -Stage Current -Force

# Remove all stages
Remove-DscConfigurationDocument -Stage Current, Previous, Pending -Force
```

---

## 6. DSC in Azure

### Azure Automation DSC

```powershell
# Connect to Azure
Connect-AzAccount

# Import DSC configuration
Import-AzAutomationDscConfiguration `
    -SourcePath 'C:\Configs\MyConfig.ps1' `
    -ResourceGroupName 'MyRG' `
    -AutomationAccountName 'MyAutomation' `
    -Published -Force

# Compile configuration
Start-AzAutomationDscCompilationJob `
    -ConfigurationName 'MyConfig' `
    -ResourceGroupName 'MyRG' `
    -AutomationAccountName 'MyAutomation'

# Register Azure VM
Register-AzAutomationDscNode `
    -AzureVMName 'MyVM' `
    -ResourceGroupName 'MyRG' `
    -AutomationAccountName 'MyAutomation' `
    -NodeConfigurationName 'MyConfig.Localhost'
```

### Azure Arc Integration

```powershell
# Enable Azure Arc
Connect-AzConnectedMachine `
    -Name 'Server01' `
    -ResourceGroupName 'MyRG' `
    -Location 'eastus'

# Deploy DSC configuration
New-AzConnectedMachineExtension `
    -ResourceGroupName 'MyRG' `
    -MachineName 'Server01' `
    -Name 'DSC' `
    -Location 'eastus' `
    -Publisher 'Microsoft.OSTCExtensions' `
    -ExtensionType 'DSCForLinux' `
    -Settings @{
        'ConfigurationFunction' = 'Config.ps1\ConfigurationName'
        'Properties' = @{
            'Arguments' = ''
        }
    }
```

---

## 7. Troubleshooting

### Common Issues

```powershell
# Check event logs
Get-WinEvent -LogName 'Microsoft-Windows-Dsc/Operational' -MaxEvents 50

# Get detailed logs
Get-WinEvent -LogName 'Microsoft-Windows-Dsc/Operational' | 
    Where-Object { $_.Level -eq 2 }

# Verbose logging
$admin = New-Object System.Management.Automation.PSCredential('Admin', (ConvertTo-SecureString 'Pass' -AsPlainText -Force))
Start-DscConfiguration -Path C:\DSC\Config -Credential $admin -Verbose -Wait

# Debug LCM
Set-DscLocalConfigurationManager -Path C:\DSC\LCMConfig -Verbose
```

### LCM Debug Mode

```powershell
# Enable debug mode
[DSCLocalConfigurationManager()]
Configuration DebugConfig {
    Node localhost {
        Settings {
            DebugMode = 'ForceModuleImport'
        }
    }
}

DebugConfig -OutputPath C:\DSC\Debug
Set-DscLocalConfigurationManager -Path C:\DSC\Debug -Force
```

### Common Error Solutions

| Error | Solution |
|-------|----------|
| Configuration not found | Check OutputPath and MOF file location |
| Access denied | Verify credentials and permissions |
| Resource not found | Install module or check resource name |
| Node not responding | Check WinRM service and firewall |

---

## Module Summary

### Key Takeaways

1. **DSC** provides declarative configuration management
2. **Configurations** describe desired state
3. **Resources** implement configuration
4. **LCM** applies configurations to nodes
5. **Push/Pull** modes for deployment
6. **Azure** integrates with Automation DSC

### Key Cmdlets

| Cmdlet | Purpose |
|--------|---------|
| `Get-DscResource` | List available resources |
| `Get-DscLocalConfigurationManager` | Get LCM settings |
| `Start-DscConfiguration` | Apply configuration |
| `Test-DscConfiguration` | Test desired state |
| `Get-DscConfiguration` | Get current configuration |

---

## Exercises

### Exercise 1: Basic Configuration
```powershell
# Create configuration that:
# 1. Creates a directory
# 2. Creates a file with content
# 3. Applies the configuration
```

### Exercise 2: Multiple Resources
```powershell
# Create configuration with:
# 1. WindowsFeature (IIS)
# 2. File (website files)
# 3. Service (W3SVC)
```

### Exercise 3: Configuration Data
```powershell
# Create parameterized configuration:
# 1. Accepts node-specific data
# 2. Configures based on role
# 3. Applies to multiple nodes
```

### Exercise 4: LCM Configuration
```powershell
# Configure LCM:
# 1. Set to Pull mode
# 2. Configure refresh frequency
# 3. Enable auto-reboot
```

---

## Additional Resources

### Official Documentation
- [DSC Overview](https://learn.microsoft.com/en-us/powershell/dsc/overview)
- [DSC Resources](https://learn.microsoft.com/en-us/powershell/dsc/get-started/)
- [DSC in Azure](https://learn.microsoft.com/en-us/azure/automation/automation-dsc-overview)

### Previous Module
[Module 19: Active Directory Administration](../19-active-directory/README.md)

### Next Module
[Module 21: Working with APIs and Web](../21-apis-web/README.md)
