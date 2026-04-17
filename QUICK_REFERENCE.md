# PowerShell Quick Reference Guide

## Table of Contents
1. [Basic Commands](#1-basic-commands)
2. [Variables and Types](#2-variables-and-types)
3. [Operators](#3-operators)
4. [Arrays and Hashtables](#4-arrays-and-hashtables)
5. [Control Flow](#5-control-flow)
6. [Functions](#6-functions)
7. [Pipeline](#7-pipeline)
8. [Files and Folders](#8-files-and-folders)
9. [Modules](#9-modules)
10. [Common Cmdlets](#10-common-cmdlets)

---

## 1. Basic Commands

### Navigation
```powershell
Get-Location          # Current directory (pwd)
Set-Location <path>   # Change directory (cd)
Get-ChildItem         # List files (ls, dir)
```

### Information
```powershell
Get-Date             # Current date/time
Get-Process           # Running processes (ps)
Get-Service           # Windows services (gsv)
Get-Host             # PowerShell host info
```

### Help
```powershell
Get-Help <cmdlet>    # Get help
Get-Command          # List commands
Get-Member           # Object properties
```

---

## 2. Variables and Types

### Creating Variables
```powershell
$name = "value"      # String
$number = 42         # Integer
$decimal = 3.14      # Double
$true = $true        # Boolean
$array = @(1,2,3)    # Array
$hash = @{}          # Hashtable
```

### Data Types
```powershell
[string]             # Text
[int]                # Integer
[double]             # Decimal
[bool]               # Boolean
[array]              # Array
[hashtable]          # Hashtable
[datetime]           # Date/time
[PSCustomObject]     # Custom object
```

---

## 3. Operators

### Arithmetic
```powershell
+   # Addition
-   # Subtraction
*   # Multiplication
/   # Division
%   # Modulo
+=  # Add and assign
```

### Comparison
```powershell
-eq     # Equal
-ne     # Not equal
-gt     # Greater than
-lt     # Less than
-ge     # Greater or equal
-le     # Less or equal
-like   # Wildcard match
-match  # Regex match
```

### Logical
```powershell
-and    # Logical AND
-or     # Logical OR
-not    # Logical NOT
!       # NOT shortcut
```

### String
```powershell
-split  # Split string
-join   # Join strings
-replace # Replace text
-f      # Format string
```

---

## 4. Arrays and Hashtables

### Arrays
```powershell
@()                 # Create array
$arr[0]            # Access by index
$arr[0..3]         # Range access
$arr += item       # Add item
$arr.Count         # Array length
```

### Hashtables
```powershell
@{}                # Create hashtable
$ht["key"]         # Access value
$ht.key            # Dot notation
$ht.Keys           # All keys
$ht.Values         # All values
$ht += @{k=v}      # Add entry
```

---

## 5. Control Flow

### If Statement
```powershell
if (condition) {
    # code
}
elseif (condition) {
    # code
}
else {
    # code
}
```

### Switch
```powershell
switch ($value) {
    "a" { # code }
    "b" { # code }
    default { # code }
}
```

### Loops
```powershell
for ($i=0; $i -lt 10; $i++) { }
foreach ($item in $collection) { }
while (condition) { }
do { } while (condition)
1..10 | ForEach-Object { }
```

---

## 6. Functions

### Basic Function
```powershell
function Verb-Noun {
    param(
        [string]$Param1,
        [int]$Param2 = 5
    )
    # code
    return $result
}
```

### Advanced Function
```powershell
function Verb-Noun {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Name
    )
    process {
        # per-item code
    }
}
```

---

## 7. Pipeline

### Common Cmdlets
```powershell
Where-Object      # Filter (where, ?)
Select-Object     # Select properties (select)
Sort-Object       # Sort (sort)
ForEach-Object    # Loop (foreach, %)
Measure-Object    # Calculate (measure)
Group-Object      # Group (group)
```

### Examples
```powershell
Get-Process | Where-Object CPU -gt 100
Get-Service | Sort-Object Status
Get-Process | Select-Object Name, Id, CPU
```

---

## 8. Files and Folders

### File Operations
```powershell
Get-Content        # Read file (cat)
Set-Content        # Write file
Add-Content        # Append to file
Test-Path          # Check existence
Copy-Item          # Copy (cp)
Move-Item          # Move (mv)
Remove-Item        # Delete (rm)
New-Item           # Create
```

### CSV/JSON
```powershell
Import-Csv         # Read CSV
Export-Csv         # Write CSV
ConvertTo-Json     # Convert to JSON
ConvertFrom-Json   # Parse JSON
```

---

## 9. Modules

### Module Commands
```powershell
Get-Module                     # List loaded modules
Get-Module -ListAvailable     # List available
Import-Module <name>          # Load module
Install-Module <name>         # Install from gallery
Remove-Module <name>          # Unload module
```

---

## 10. Common Cmdlets

### System
```powershell
Get-ComputerInfo       # System information
Get-WmiObject          # WMI queries
Get-CimInstance        # CIM queries
Invoke-Command         # Remote execution
Get-EventLog           # Event logs
```

### Output
```powershell
Write-Host            # Output to screen
Write-Output          # Output to pipeline
Write-Error           # Error output
Write-Warning         # Warning output
Write-Verbose         # Verbose output
Write-Debug           # Debug output
```

### Error Handling
```powershell
try {
    # code
}
catch {
    $_.Exception.Message
}
finally {
    # cleanup
}
```

---

## Common Parameters

| Parameter | Description |
|-----------|-------------|
| -ErrorAction | How to handle errors |
| -Verbose | Show detailed output |
| -Debug | Show debug info |
| -WhatIf | Preview changes |
| -Confirm | Prompt for confirmation |
| -Credential | User credentials |

## Error Action Values

| Value | Behavior |
|-------|----------|
| Continue | Show error, continue (default) |
| Stop | Throw terminating error |
| SilentlyContinue | Hide error |
| Inquire | Ask user |

---

## Useful Shortcuts

### Aliases
| Alias | Command |
|-------|---------|
| gci | Get-ChildItem |
| gps | Get-Process |
| gsv | Get-Service |
| where | Where-Object |
| select | Select-Object |
| sort | Sort-Object |
| foreach | ForEach-Object |

### Special Variables
| Variable | Description |
|----------|-------------|
| $_ | Current pipeline object |
| $PSVersionTable | PowerShell version |
| $env: | Environment variables |
| $null | Null value |
| $true | Boolean true |
| $false | Boolean false |
| $error | Error collection |

---

## Links

- [Official Documentation](https://docs.microsoft.com/en-us/powershell/)
- [PowerShell Gallery](https://www.powershellgallery.com/)
- [Pester Testing](https://pester.dev/)
