# Module 13: Modules and Snap-ins

## Learning Objectives
- Understand PowerShell module types
- Find and install modules
- Create custom modules
- Use module cmdlets

## Table of Contents
1. [Module Types](#1-module-types)
2. [Finding Modules](#2-finding-modules)
3. [Installing Modules](#3-installing-modules)
4. [Creating Modules](#4-creating-modules)
5. [Module Best Practices](#5-module-best-practices)

---

## 1. Module Types

| Type | Description | Extension |
|------|-------------|-----------|
| Script Module | PowerShell code | `.psm1` |
| Manifest Module | Module metadata | `.psd1` |
| Binary Module | Compiled code | `.dll` |
| Dynamic Module | Created in memory | N/A |

### Module Locations

```powershell
# Check module paths
$env:PSModulePath -split ';'

# Default locations
# - Windows PowerShell: C:\Program Files\WindowsPowerShell\Modules
# - PowerShell 7+: $HOME\Documents\PowerShell\Modules
```

---

## 2. Finding Modules

### Get-Module

```powershell
# List loaded modules
Get-Module

# List available modules
Get-Module -ListAvailable

# Find specific module
Get-Module -ListAvailable -Name Pester

# Find modules by name pattern
Get-Module -ListAvailable -Name *Azure*
```

### PowerShell Gallery

Search online: https://www.powershellgallery.com

```powershell
# Find module online
Find-Module -Name Pester

# Search by tag
Find-Module -Tag Security

# Find module by command
Find-Command -ModuleName Az.Compute
```

---

## 3. Installing Modules

### Install-Module

```powershell
# Install from gallery (PowerShell 5+)
Install-Module -Name Pester -RequiredVersion 5.0

# Install for current user
Install-Module -Name Pester -Scope CurrentUser

# Update module
Update-Module -Name Pester

# Uninstall module
Uninstall-Module -Name Pester
```

### Manual Installation

```powershell
# Copy module folder to module path
Copy-Item -Path .\MyModule -Destination $HOME\Documents\PowerShell\Modules -Recurse
```

---

## 4. Creating Modules

### Basic Script Module (.psm1)

```powershell
# MyModule.psm1

function Get-ServerInfo {
    param([string]$ComputerName = $env:COMPUTERNAME)
    Get-CimInstance Win32_ComputerSystem -ComputerName $ComputerName
}

function Test-Port {
    param([string]$ComputerName, [int]$Port)
    Test-NetConnection -ComputerName $ComputerName -Port $Port
}

Export-ModuleMember -Function Get-ServerInfo, Test-Port
```

### Module Manifest (.psd1)

```powershell
# MyModule.psd1
@{
    ModuleVersion = '1.0.0'
    GUID = '12345678-1234-1234-1234-123456789012'
    Author = 'Your Name'
    Description = 'My custom module'
    RootModule = 'MyModule.psm1'
    FunctionsToExport = @('Get-ServerInfo', 'Test-Port')
    CmdletsToExport = @()
    VariablesToExport = @()
    AliasesToExport = @()
}
```

### Using Modules

```powershell
# Import module
Import-Module .\MyModule.psm1
Import-Module .\MyModule -Force  # Reload

# Use functions
Get-ServerInfo -ComputerName Server01
Test-Port -ComputerName Server01 -Port 443

# Remove module
Remove-Module MyModule
```

---

## 5. Module Best Practices

### Structure

```
MyModule/
├── MyModule.psd1      # Manifest
├── MyModule.psm1      # Module code
├── Functions/
│   ├── Get-Data.ps1
│   └── Set-Data.ps1
└── Tests/
    └── MyModule.Tests.ps1
```

### Best Practices

1. **Use manifests** - Document module metadata
2. **Export selectively** - Only export public functions
3. **Versioning** - Follow semver
4. **Documentation** - Include help

---

## Exercises

### Exercise 1: Module Discovery
```powershell
# List all installed modules
Get-Module -ListAvailable | Select-Object Name, Version

# Find modules with specific command
Get-Command -Name *Azure* -Module Azure*
```

### Exercise 2: Create Module
```powershell
# Create a simple module with 2-3 functions
# Test importing and using it
```

---

## Additional Resources

### Official Documentation
- [about_Modules](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_modules)

### Previous Module
[Module 12: Working with Objects](../12-working-with-objects/README.md)

### Next Module
[Module 14: Remote Management](../14-remoting/README.md)
