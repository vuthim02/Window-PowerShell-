# Module 8: Functions and Scripts

## Learning Objectives
By the end of this module, you will:
- Write basic functions
- Create functions with parameters
- Use advanced function features
- Write PowerShell scripts
- Add help documentation
- Understand scope in functions

## Table of Contents
1. [Introduction to Functions](#1-introduction-to-functions)
2. [Basic Functions](#2-basic-functions)
3. [Function Parameters](#3-function-parameters)
4. [Advanced Functions](#4-advanced-functions)
5. [Returning Values](#5-returning-values)
6. [PowerShell Scripts](#6-powershell-scripts)
7. [Comment-Based Help](#7-comment-based-help)
8. [Scope in Functions](#8-scope-in-functions)
9. [Exercises](#exercises)

---

## 1. Introduction to Functions

### What is a Function?

A **function** is a named block of code that performs a specific task and can be reused.

### Why Use Functions?

```powershell
# Without function
Write-Host "Starting backup..."
Write-Host "Backing up C:\Data to D:\Backup"
Write-Host "Backup complete!"

Write-Host "Starting backup..."
Write-Host "Backing up C:\Files to D:\Archive"
Write-Host "Backup complete!"

# With function
function Start-Backup {
    param($Source, $Destination)
    Write-Host "Starting backup..."
    Write-Host "Backing up $Source to $Destination"
    Write-Host "Backup complete!"
}

Start-Backup -Source "C:\Data" -Destination "D:\Backup"
Start-Backup -Source "C:\Files" -Destination "D:\Archive"
```

### Function vs Cmdlet

| Feature | Function | Cmdlet |
|---------|----------|--------|
| Written in | PowerShell script | C# or PowerShell |
| Compiled | No | Yes |
| Installation | Copy to module/script | Requires module |
| Speed | Slightly slower | Faster |
| Flexibility | Very flexible | Less flexible |

---

## 2. Basic Functions

### Function Syntax

```powershell
function Function-Name {
    # code
}
```

### Simple Functions

```powershell
function Get-ServerStatus {
    Write-Host "Server is running"
    Write-Host "CPU: $(Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average | Select-Object -ExpandProperty Average)%"
    Write-Host "Memory: $((Get-CimInstance Win32_OperatingSystem | Select-Object -ExpandProperty TotalVisibleMemorySize -First 1) / 1MB) GB"
}
```

### Calling Functions

```powershell
# Call by name
Get-ServerStatus

# Call with arguments (if defined)
function Greet {
    param($Name)
    Write-Host "Hello, $Name!"
}
Greet "John"
```

### Function with Multiple Commands

```powershell
function Get-SystemSummary {
    # System info
    $os = Get-CimInstance Win32_OperatingSystem
    $cpu = Get-CimInstance Win32_Processor
    
    # Calculate values
    $totalMem = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
    $freeMem = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
    $usedMem = $totalMem - $freeMem
    $cpuUsage = ($cpu | Measure-Object -Property LoadPercentage -Average).Average
    
    # Output
    Write-Host "=== System Summary ==="
    Write-Host "Computer: $($os.CSName)"
    Write-Host "OS: $($os.Caption)"
    Write-Host "Memory: $usedMem / $totalMem GB used"
    Write-Host "CPU: $cpuUsage%"
}
```

### Function Output

```powershell
# Functions return the value of the last expression
function Get-Square {
    param($Number)
    $Number * $Number
}

$result = Get-Square 5
Write-Host "5 squared is $result"
```

---

## 3. Function Parameters

### Param Block

```powershell
function Function-Name {
    param(
        # parameters here
    )
    # code
}
```

### Basic Parameters

```powershell
function Add-Numbers {
    param(
        $First,
        $Second
    )
    $First + $Second
}

Add-Numbers -First 5 -Second 3    # 8
Add-Numbers 5 3                   # 8 (positional)
```

### Parameter Types

```powershell
function Show-Value {
    param(
        [string]$Text,
        [int]$Count,
        [bool]$IsEnabled
    )
    
    if ($IsEnabled) {
        for ($i = 0; $i -lt $Count; $i++) {
            Write-Host $Text
        }
    }
}

Show-Value -Text "Hello" -Count 3 -IsEnabled $true
```

### Default Values

```powershell
function Get-Greeting {
    param(
        [string]$Name = "World",
        [int]$Times = 1
    )
    
    for ($i = 0; $i -lt $Times; $i++) {
        Write-Host "Hello, $Name!"
    }
}

Get-Greeting                  # Hello, World!
Get-Greeting "John"           # Hello, John!
Get-Greeting -Times 3        # Hello, World! (3 times)
```

### Mandatory Parameters

```powershell
function New-User {
    param(
        [Parameter(Mandatory)]
        [string]$Username,
        
        [Parameter(Mandatory)]
        [string]$Password
    )
    
    Write-Host "Creating user: $Username"
}

New-User -Username "john" -Password "pass123"
# New-User will prompt for missing mandatory params
```

### Parameter Sets

```powershell
function Get-Data {
    param(
        [Parameter(ParameterSetName="ByName")]
        [string]$Name,
        
        [Parameter(ParameterSetName="ById")]
        [int]$Id,
        
        [Parameter(ParameterSetName="All")]
        [switch]$All
    )
    
    switch ($PSCmdlet.ParameterSetName) {
        "ByName" { Write-Host "Getting by name: $Name" }
        "ById" { Write-Host "Getting by ID: $Id" }
        "All" { Write-Host "Getting all data" }
    }
}

Get-Data -Name "John"
Get-Data -Id 123
Get-Data -All
```

### Switch Parameters

```powershell
function Format-Report {
    param(
        [switch]$IncludeDetails,
        [switch]$ShowSummary
    )
    
    Write-Host "Generating report..."
    
    if ($IncludeDetails) {
        Write-Host "- Including details"
    }
    
    if ($ShowSummary) {
        Write-Host "- Including summary"
    }
}

Format-Report
Format-Report -IncludeDetails
Format-Report -IncludeDetails -ShowSummary
```

### Parameter Validation

```powershell
function Set-Percentage {
    param(
        [ValidateRange(0, 100)]
        [int]$Value
    )
    
    Write-Host "Valid percentage: $Value"
}

Set-Percentage -Value 50   # Works
Set-Percentage -Value 150 # Error!
```

### More Validation Attributes

```powershell
function Register-User {
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Username,
        
        [ValidateLength(8, 100)]
        [string]$Password,
        
        [ValidatePattern("^[a-z]+@[a-z]+\.[a-z]+$")]
        [string]$Email,
        
        [ValidateSet("Admin", "User", "Guest")]
        [string]$Role = "User"
    )
    
    Write-Host "User registered: $Username ($Role)"
}
```

---

## 4. Advanced Functions

### CmdletBinding

Turn a function into an advanced function with common parameters:

```powershell
function Get-ProcessInfo {
    [CmdletBinding()]
    param()
    
    Get-Process | Select-Object Name, Id, CPU
}

# Now has access to common parameters:
Get-ProcessInfo -Verbose
Get-ProcessInfo -WhatIf
```

### Common Parameters

| Parameter | Description |
|-----------|-------------|
| `-Verbose` | Show detailed operations |
| `-Debug` | Show debug messages |
| `-ErrorAction` | How to handle errors |
| `-WarningAction` | How to handle warnings |
| `-WhatIf` | Preview without executing |
| `-Confirm` | Prompt before executing |

### ShouldProcess

Add WhatIf/Confirm support:

```powershell
function Stop-ServiceSafely {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory)]
        [string]$ServiceName
    )
    
    if ($PSCmdlet.ShouldProcess($ServiceName, "Stop service")) {
        Stop-Service -Name $ServiceName -Force
        Write-Verbose "Service $ServiceName stopped"
    }
}

Stop-ServiceSafely -ServiceName "Spooler" -WhatIf
Stop-ServiceSafely -ServiceName "Spooler" -Confirm
```

### Pipeline Parameters

```powershell
function Measure-StringLength {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [string]$Text
    )
    
    process {
        [PSCustomObject]@{
            Text = $Text
            Length = $Text.Length
        }
    }
}

"Hello" | Measure-StringLength
"World" | Measure-StringLength
"Hello", "World" | Measure-StringLength
```

### Pipeline with Begin/Process/End

```powershell
function Get-LongestLine {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [string]$Text
    )
    
    begin {
        $maxLength = 0
        $longest = ""
    }
    
    process {
        if ($Text.Length -gt $maxLength) {
            $maxLength = $Text.Length
            $longest = $Text
        }
    }
    
    end {
        [PSCustomObject]@{
            LongestText = $longest
            Length = $maxLength
        }
    }
}

"Short", "Medium text", "The longest text here" | Get-LongestLine
```

---

## 5. Returning Values

### Implicit Return

PowerShell returns the value of the last expression:

```powershell
function Get-Sum {
    param($a, $b)
    $a + $b  # This is returned
}

$result = Get-Sum 5 3
Write-Host "Result: $result"  # Result: 8
```

### Explicit Return

Use the `return` keyword:

```powershell
function Get-Sum {
    param($a, $b)
    return $a + $b
}

$result = Get-Sum 5 3
Write-Host "Result: $result"  # Result: 8
```

### Return and Exit

```powershell
function Get-Value {
    param($x)
    
    if ($x -lt 0) {
        return $null  # Return null for invalid input
    }
    
    return $x * 2
}

Get-Value 5   # 10
Get-Value -5  # $null
```

### Returning Multiple Values

```powershell
function Get-Stats {
    param([int[]]$Numbers)
    
    return [PSCustomObject]@{
        Sum = ($Numbers | Measure-Object -Sum).Sum
        Average = ($Numbers | Measure-Object -Average).Average
        Count = $Numbers.Count
        Min = ($Numbers | Measure-Object -Minimum).Minimum
        Max = ($Numbers | Measure-Object -Maximum).Maximum
    }
}

Get-Stats -Numbers 1, 5, 10, 15, 20
```

### Write-Output vs Return

```powershell
function Test-WriteVsReturn {
    Write-Host "This writes to host"
    Write-Output "This goes to pipeline"
    return "This is returned"
}

$result = Test-WriteVsReturn
# Shows: This writes to host
# Returns: This goes to pipeline, This is returned
```

---

## 6. PowerShell Scripts

### Creating a Script

Save PowerShell code in a `.ps1` file:

```powershell
# hello.ps1
Write-Host "Hello, World!"
Write-Host "Welcome to PowerShell!"
```

### Running Scripts

```powershell
# Run script
.\hello.ps1

# Run with path
C:\Scripts\hello.ps1

# Run with dot-sourcing (runs in current scope)
. C:\Scripts\hello.ps1
```

### Script Parameters

```powershell
# greeting.ps1
param(
    [string]$Name = "World",
    [int]$Times = 1
)

for ($i = 0; $i -lt $Times; $i++) {
    Write-Host "Hello, $Name!"
}
```

```powershell
# Run with parameters
.\greeting.ps1
.\greeting.ps1 -Name "John" -Times 3
.\greeting.ps1 "Alice" 2
```

### Script Requires Statement

```powershell
# Add at top of script
#Requires -Version 5.1
#Requires -RunAsAdministrator

param()

Write-Host "Script starting..."
```

### #Requires Options

```powershell
# Require minimum version
#Requires -Version 7.0

# Require module
#Requires -Modules ActiveDirectory

# Require admin rights
#Requires -RunAsAdministrator

# Require PowerShell edition
#Requires -PSEdition Desktop
#Requires -PSEdition Core
```

### Script Variables

```powershell
# greeting.ps1
param(
    [string]$Message = "Hello"
)

$script:Greeting = $Message  # Script-scoped

function Show-Greeting {
    Write-Host $script:Greeting
}

Show-Greeting
```

### Script Exit Codes

```powershell
# Exit with code
param(
    [switch]$Success
)

if ($Success) {
    Write-Host "Operation succeeded"
    exit 0
}
else {
    Write-Host "Operation failed"
    exit 1
}
```

```powershell
# Check exit code
.\script.ps1 -Success
echo $LASTEXITCODE  # 0
```

---

## 7. Comment-Based Help

### Basic Help Template

```powershell
<#
.SYNOPSIS
    Short description of the function.

.DESCRIPTION
    Detailed description of what the function does.

.PARAMETER Name
    Description of the Name parameter.

.PARAMETER Age
    Description of the Age parameter.

.EXAMPLE
    Get-Person -Name "John" -Age 30

.EXAMPLE
    Get-Person "Jane" 25

.NOTES
    Additional notes about the function.
#>
function Get-Person {
    param(
        [string]$Name,
        [int]$Age
    )
    
    [PSCustomObject]@{
        Name = $Name
        Age = $Age
    }
}
```

### Help Sections

| Tag | Description |
|-----|-------------|
| `.SYNOPSIS` | Brief one-line description |
| `.DESCRIPTION` | Full description |
| `.PARAMETER` | Parameter documentation |
| `.EXAMPLE` | Usage examples |
| `.INPUTS` | Expected input types |
| `.OUTPUTS` | Output object types |
| `.NOTES` | Additional information |
| `.LINK` | Related links |
| `.COMPONENT` | Component name |
| `.ROLE` | User role |
| `.FUNCTIONALITY` | Operation description |

### Parameter Help

```powershell
<#
.PARAMETER Name
    The name of the person.
    This parameter is mandatory.
    
.PARAMETER Age
    The age of the person.
    Must be between 0 and 150.
#>
```

### Example Help

```powershell
<#
.EXAMPLE
    Get-ProcessInfo -Name notepad
    Gets process information for notepad.

.EXAMPLE
    Get-ProcessInfo -Name "chrome", "firefox"
    Gets information for multiple processes.

.EXAMPLE
    Get-ProcessInfo -Name "code" -Detailed
    Gets detailed information with additional properties.
#>
```

### Getting Help

```powershell
# View help
Get-Help Get-Person

# View full help
Get-Help Get-Person -Full

# View examples
Get-Help Get-Person -Examples

# View online
Get-Help Get-Person -Online
```

---

## 8. Scope in Functions

### Understanding Scope

Functions run in their own scope by default:

```powershell
$x = 1

function Test-Scope {
    $x = 10  # Different from global $x
    Write-Host "Inside function: $x"
}

Test-Scope
Write-Host "Outside function: $x"
# Output:
# Inside function: 10
# Outside function: 1
```

### Using $script:

Access script scope from within function:

```powershell
$config = "default"

function Update-Config {
    $script:config = "updated"
    Write-Host "Function sees: $script:config"
}

Update-Config
Write-Host "Script sees: $config"
# Both show: updated
```

### Using $global:

Access global scope (avoid if possible):

```powershell
$global:appName = "MyApp"

function Set-AppName {
    $global:appName = "NewApp"
}

Set-AppName
Write-Host $global:appName  # NewApp
```

### Using $using: (PowerShell 3.0+)

Pass variables by value to Invoke-Command:

```powershell
$name = "John"

Invoke-Command -ScriptBlock {
    Write-Host "Hello, $using:name"
}
```

### Passing Parameters by Reference

```powershell
function Increment-Value {
    param(
        [ref]$Value
    )
    $Value.Value++
}

$num = 5
Increment-Value ([ref]$num)
Write-Host $num  # 6
```

### Private Variables

Variables starting with `_` are private:

```powershell
function Get-Data {
    $_privateHelper = "I'm hidden"
    return $privateHelper  # Error if called outside
}
```

---

## Module Summary

### Key Takeaways

1. **Functions** are reusable blocks of code
2. **Parameters** make functions flexible
3. **CmdletBinding** adds common parameters
4. **Pipeline input** uses Begin/Process/End
5. **Scripts** are `.ps1` files
6. **Comment-based help** documents your code
7. **Scope** controls variable visibility

### Function Template

```powershell
function Verb-Noun {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [ValidateSet("A", "B")]
        [string]$Param1 = "Default"
    )
    
    begin {
        # Setup code
    }
    
    process {
        # Per-item code
    }
    
    end {
        # Cleanup code
    }
}
```

### Script Template

```powershell
#Requires -Version 5.1

<#
.SYNOPSIS
    Brief description.

.DESCRIPTION
    Detailed description.

.PARAMETER Name
    Parameter description.

.EXAMPLE
    .\Script.ps1 -Name "Value"

.NOTES
    Author: Your Name
    Date: 2024
#>

param(
    [string]$Name
)

# Script code here
```

---

## Exercises

### Exercise 1: Basic Function
Create a function `Add-Two` that:
1. Takes a number
2. Returns the number plus 2
3. Test it with several values

### Exercise 2: Function with Multiple Parameters
Create `Get-RectangleArea` that:
1. Takes width and height
2. Returns the area
3. Handles zero/negative values

### Exercise 3: Advanced Function
Create `Get-DiskSpace` that:
1. Takes a drive letter
2. Returns formatted disk info
3. Supports pipeline input
4. Has WhatIf/Confirm support

### Exercise 4: Script with Parameters
Create a script `Check-Service.ps1` that:
1. Takes service name as parameter
2. Shows service status
3. Optionally starts/stops the service
4. Has comment-based help

### Exercise 5: Pipeline Function
Create `ConvertTo-Fahrenheit` that:
1. Accepts Celsius values from pipeline
2. Converts to Fahrenheit
3. Outputs custom object with both values

### Exercise 6: Validation
Create `Set-PortNumber` that:
1. Takes a port number
2. Validates it's 1-65535
3. Shows error for invalid input

### Exercise 7: Utility Script
Create a utility script that:
1. Has multiple helper functions
2. Main function orchestrates the helpers
3. Full comment-based help
4. Error handling

---

## Additional Resources

### Official Documentation
- [about_Functions](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_functions)
- [about_Functions_Advanced](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_functions_advanced)
- [about_Scripts](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_scripts)

### Previous Module
[Module 7: Control Flow and Loops](../07-control-flow/README.md)

### Next Module
[Module 9: Error Handling and Debugging](../09-error-handling/README.md)
