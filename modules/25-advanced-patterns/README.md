# Module 25: Advanced Scripting Patterns

## Learning Objectives
By the end of this module, you will:
- Master splatting
- Use dynamic parameters
- Work with classes
- Implement script modules
- Use advanced pipeline techniques
- Build production-ready scripts

## Table of Contents
1. [Splatting](#1-splatting)
2. [Dynamic Parameters](#2-dynamic-parameters)
3. [PowerShell Classes](#3-powershell-classes)
4. [Script Modules](#4-script-modules)
5. [Advanced Pipeline](#5-advanced-pipeline)
6. [Design Patterns](#6-design-patterns)
7. [Exercises](#exercises)

---

## 1. Splatting

### What is Splatting?

Splatting passes parameters as a hashtable instead of individually.

### Basic Splatting

```powershell
# Without splatting
New-Item -Path C:\test.txt -ItemType File -Force

# With splatting
$params = @{
    Path = "C:\test.txt"
    ItemType = "File"
    Force = $true
}

New-Item @params
```

### When to Use Splatting

```powershell
# Many parameters
Get-Process -Name "notepad" -ComputerName "Server01" -ErrorAction SilentlyContinue

$params = @{
    Name = "notepad"
    ComputerName = "Server01"
    ErrorAction = "SilentlyContinue"
}

# Conditional parameters
$params = @{
    ComputerName = "Server01"
}

if ($credential) {
    $params.Credential = $credential
}

Invoke-Command @params -ScriptBlock { Get-Process }
```

### Array Splatting

```powershell
# For positional parameters
$args = @("Server01", "ServiceName")
Start-Service @args

# Multiple splats
$splat1 = @{ ComputerName = "Server01" }
$splat2 = @{ Credential = $cred }

Invoke-Command @splat1 @splat2 -ScriptBlock { Get-Service }
```

### Verbose/Debug Splatting

```powershell
$common = @{
    Path = "C:\file.txt"
    Force = $true
}

# Add verbose
$verbose = @{ Verbose = $true }
New-Item @common @verbose
```

---

## 2. Dynamic Parameters

### What are Dynamic Parameters?

Parameters that only exist under certain conditions.

### Creating Dynamic Parameters

```powershell
function Get-Data {
    [CmdletBinding()]
    param()
    
    DynamicParam {
        # Build parameter dictionary
        $paramDictionary = New-Object System.Management.Automation.RuntimeDefinedParameterDictionary
        
        # Create attribute collection
        $attributeCollection = New-Object System.Collections.ObjectModel.Collection[System.Attribute]
        
        # Create Parameter attribute
        $paramAttribute = New-Object System.Management.Automation.ParameterAttribute
        $paramAttribute.Mandatory = $true
        $paramAttribute.HelpMessage = "Select a database"
        
        # Add to collection
        $attributeCollection.Add($paramAttribute)
        
        # Create parameter
        $param = New-Object System.Management.Automation.RuntimeDefinedParameter(
            "Database",
            [string],
            $attributeCollection
        )
        
        # Add to dictionary
        $paramDictionary.Add("Database", $param)
        
        return $paramDictionary
    }
    
    process {
        # Access dynamic parameter
        $Database = $PSBoundParameters.Database
        Write-Output "Connecting to: $Database"
    }
}
```

### Dynamic Parameter Examples

```powershell
# Parameter based on another parameter
function Get-Item {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [ValidateSet('File', 'Directory')]
        [string]$Type
    )
    
    DynamicParam {
        if ($Type -eq 'File') {
            # Return file parameter
        }
        else {
            # Return directory parameter
        }
    }
}
```

---

## 3. PowerShell Classes

### What are Classes?

Classes define custom types with properties and methods.

### Defining a Class

```powershell
class Person {
    # Properties
    [string]$Name
    [int]$Age
    [string]$Email
    
    # Static property
    static [int]$Count = 0
    
    # Constructor
    Person() {
        [Person]::Count++
    }
    
    Person([string]$name) {
        $this.Name = $name
        [Person]::Count++
    }
    
    # Methods
    [void] Introduce() {
        Write-Host "Hello, I'm $this.Name"
    }
    
    [bool] CanVote() {
        return $this.Age -ge 18
    }
    
    # Static method
    static [int] GetCount() {
        return [Person]::Count
    }
}
```

### Using Classes

```powershell
# Create instance
$person = [Person]::new()
$person.Name = "John"
$person.Age = 30
$person.Introduce()

# With constructor
$person2 = [Person]::new("Jane", 25)

# Static access
[Person]::GetCount()

# Type checking
$person -is [Person]
$person -is [object]
```

### Class Inheritance

```powershell
class Animal {
    [string]$Name
    
    [void] Speak() {
        Write-Host "..."
    }
}

class Dog : Animal {
    [string]$Breed
    
    [void] Speak() {
        Write-Host "Woof!"
    }
    
    [void] Fetch() {
        Write-Host "Fetching ball!"
    }
}

class Cat : Animal {
    [bool]$Indoor
    
    [void] Speak() {
        Write-Host "Meow!"
    }
}

$dog = [Dog]::new()
$dog.Name = "Buddy"
$dog.Breed = "Labrador"
$dog.Speak()
```

### Classes with Validation

```powershell
class User {
    [ValidateNotNullOrEmpty()]
    [string]$Username
    
    [ValidateRange(18, 150)]
    [int]$Age
    
    [ValidatePattern('^[a-z]+@[a-z]+\.[a-z]+$')]
    [string]$Email
    
    [ValidateSet('Admin', 'User', 'Guest')]
    [string]$Role = 'User'
    
    User([string]$username, [int]$age) {
        $this.Username = $username
        $this.Age = $age
    }
}

$user = [User]::new("johndoe", 25)
```

---

## 4. Script Modules

### Module Structure

```
MyModule/
├── MyModule.psd1      # Module manifest
├── MyModule.psm1      # Module script
├── Private/           # Internal functions
│   └── Helper.ps1
├── Public/            # Exported functions
│   ├── Get-Data.ps1
│   └── Set-Data.ps1
└── Tests/             # Pester tests
    └── MyModule.Tests.ps1
```

### Module Manifest

```powershell
# MyModule.psd1
@{
    RootModule = 'MyModule.psm1'
    ModuleVersion = '1.0.0'
    GUID = 'xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx'
    Author = 'Your Name'
    CompanyName = 'Your Company'
    Copyright = '(c) 2024 Your Name. All rights reserved.'
    Description = 'Module description'
    PowerShellVersion = '5.1'
    FunctionsToExport = @(
        'Get-Data',
        'Set-Data'
    )
    CmdletsToExport = @()
    VariablesToExport = @()
    AliasesToExport = @()
    PrivateData = @{
        PSData = @{
            Tags = @('Tag1', 'Tag2')
            ProjectUri = 'https://github.com/yourname/module'
        }
    }
}
```

### Module Script

```powershell
# MyModule.psm1

# Import private functions
. "$PSScriptRoot\Private\Helper.ps1"

# Import public functions
. "$PSScriptRoot\Public\Get-Data.ps1"
. "$PSScriptRoot\Public\Set-Data.ps1"

# Export public functions
Export-ModuleMember -Function 'Get-Data', 'Set-Data'
```

### Private Functions

```powershell
# Private/Helper.ps1

function Convert-DateFormat {
    param([datetime]$Date)
    
    return $Date.ToString("yyyy-MM-dd")
}

function Write-LogMessage {
    param([string]$Message)
    
    Write-Verbose "[$(Get-Date)] $Message"
}
```

### Public Functions

```powershell
# Public/Get-Data.ps1

function Get-Data {
    <#
    .SYNOPSIS
        Gets data from the system.
    
    .DESCRIPTION
        Retrieves data with specified filters.
    
    .EXAMPLE
        Get-Data -Filter "value"
    #>
    [CmdletBinding()]
    param(
        [Parameter()]
        [string]$Filter
    )
    
    Write-LogMessage "Retrieving data..."
    
    $result = @()
    # Implementation
    
    return $result
}
```

---

## 5. Advanced Pipeline

### Process Block Pattern

```powershell
function Get-ProcessedData {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [psobject]$InputObject,
        
        [Parameter()]
        [string]$Property = "Name"
    )
    
    process {
        foreach ($item in $InputObject) {
            [PSCustomObject]@{
                Original = $item
                Processed = $item.$Property.ToUpper()
                Timestamp = Get-Date
            }
        }
    }
}

# Usage
1..5 | Get-ProcessedData -Property Value
```

### Pipeline Input Patterns

```powershell
# ByValue - accepts objects from pipeline
function Accept-ByValue {
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipeline)]
        [int[]]$Numbers
    )
    
    process {
        foreach ($num in $Numbers) {
            $num * 2
        }
    }
}

# ByPropertyName - binds by property name
function Accept-ByProperty {
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)]
        [string[]]$ComputerName
    )
    
    process {
        foreach ($computer in $ComputerName) {
            Get-CimInstance Win32_OperatingSystem -ComputerName $computer
        }
    }
}

# Usage
@{ ComputerName = 'Server01' }, @{ ComputerName = 'Server02' } | Accept-ByProperty
```

### Stream Processing

```powershell
function Get-StreamingData {
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipeline)]
        [int[]]$Numbers,
        
        [int]$BatchSize = 100
    )
    
    begin {
        $batch = @()
    }
    
    process {
        foreach ($num in $Numbers) {
            $batch += $num
            
            if ($batch.Count -ge $BatchSize) {
                Process-Batch $batch
                $batch = @()
            }
        }
    }
    
    end {
        if ($batch.Count -gt 0) {
            Process-Batch $batch
        }
    }
    
    function Process-Batch($items) {
        $items | Measure-Object -Sum
    }
}
```

---

## 6. Design Patterns

### Command Pattern

```powershell
# Command interface
class Command {
    [void] Execute() { }
}

# Concrete command
class GetProcessCommand : Command {
    [string]$ComputerName
    
    [void] Execute() {
        Get-Process -ComputerName $this.ComputerName
    }
}

# Invoker
class CommandManager {
    [Command[]]$Commands = @()
    
    [void] AddCommand([Command]$cmd) {
        $this.Commands += $cmd
    }
    
    [void] ExecuteAll() {
        foreach ($cmd in $this.Commands) {
            $cmd.Execute()
        }
    }
}

# Usage
$manager = [CommandManager]::new()
$manager.AddCommand([GetProcessCommand]::new())
$manager.ExecuteAll()
```

### Provider Pattern

```powershell
class DataProvider {
    [object] GetData() { return $null }
}

class SqlProvider : DataProvider {
    [string]$ConnectionString
    
    [object] GetData() {
        # SQL implementation
        Write-Host "Getting data from SQL"
        return $null
    }
}

class ApiProvider : DataProvider {
    [string]$BaseUrl
    
    [object] GetData() {
        # API implementation
        Write-Host "Getting data from API"
        return Invoke-RestMethod $this.BaseUrl
    }
}

# Usage
$provider = [SqlProvider]::new()
$provider.ConnectionString = "..."
$provider.GetData()
```

### Factory Pattern

```powershell
class OutputFormatter {
    static [string] Format([object]$Data, [string]$Type) {
        switch ($Type) {
            'JSON' { return $Data | ConvertTo-Json }
            'CSV' { return $Data | ConvertTo-Csv -NoTypeInformation }
            'Table' { return $Data | Format-Table | Out-String }
            default { return $Data | Out-String }
        }
    }
}

# Usage
$formatter = [OutputFormatter]::Format($data, 'JSON')
```

---

## Module Summary

### Key Takeaways

1. **Splatting** improves readability and flexibility
2. **Dynamic parameters** add conditional parameters
3. **Classes** enable object-oriented design
4. **Modules** organize reusable code
5. **Advanced pipeline** handles complex data flows
6. **Design patterns** solve common problems

### Key Techniques

| Pattern | Use Case |
|---------|----------|
| Splatting | Many parameters |
| DynamicParam | Conditional parameters |
| Class | Object-oriented design |
| Module | Code organization |
| Pipeline | Stream processing |

---

## Exercises

### Exercise 1: Splatting
```powershell
# 1. Refactor a function with many parameters to use splatting
# 2. Add conditional parameters
```

### Exercise 2: Class Design
```powershell
# 1. Create a class hierarchy (Animal -> Dog, Cat)
# 2. Add properties and methods
# 3. Create instances and use them
```

### Exercise 3: Module Creation
```powershell
# 1. Create a module with 3 functions
# 2. Add manifest
# 3. Export functions
# 4. Test the module
```

### Exercise 4: Pipeline Advanced
```powershell
# 1. Create a function with begin/process/end
# 2. Handle pipeline input
# 3. Implement batch processing
```

---

## Additional Resources

### Official Documentation
- [about_Classes](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_classes)
- [about_Modules](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_modules)

### Previous Module
[Module 24: Script Analysis and Best Practices](../24-script-analysis/README.md)

### Next Module
[Module 26: Terminal Customization](../26-terminal-customization/README.md)
