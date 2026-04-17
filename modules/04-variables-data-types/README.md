# Module 4: Variables and Data Types

## Learning Objectives
By the end of this module, you will:
- Understand what variables are in PowerShell
- Create and use variables
- Work with different data types
- Use type accelerators and casting
- Understand automatic variables
- Work with variable cmdlets

## Table of Contents
1. [Introduction to Variables](#1-introduction-to-variables)
2. [Variable Basics](#2-variable-basics)
3. [Data Types](#3-data-types)
4. [Type Casting](#4-type-casting)
5. [Automatic Variables](#5-automatic-variables)
6. [Variable Operations](#6-variable-operations)
7. [Variable Scope](#7-variable-scope)
8. [Exercises](#exercises)

---

## 1. Introduction to Variables

### What is a Variable?

A **variable** is a named storage location that holds a value. In PowerShell, variables:
- Start with a `$` symbol
- Can contain letters, numbers, and underscores
- Are case-insensitive
- Can hold any type of data

### Why Use Variables?

```powershell
# Without variables
Write-Host "Hello, Administrator!"
Write-Host "Welcome, Administrator!"

# With variables
$name = "Administrator"
Write-Host "Hello, $name!"
Write-Host "Welcome, $name!"
```

### Variable Names

| Valid Names | Invalid Names |
|-------------|---------------|
| `$name` | `$123name` (starts with number) |
| `$Name` | `$name-value` (hyphen not allowed) |
| `$user_name` | `$user name` (spaces not allowed) |
| `$computerName` | - |
| `$env:APPDATA` | - |

### Naming Conventions

PowerShell uses **PascalCase** for variables:

```powershell
# Good naming
$computerName = "Server01"
$userProfile = $env:USERPROFILE
$processCount = 42

# Avoid
$n = "Server01"      # Too short
$foo = "bar"          # Not descriptive
```

---

## 2. Variable Basics

### Creating Variables

```powershell
# Simple assignment
$name = "John"
$age = 30
$isActive = $true
```

### Viewing Variables

```powershell
# Display variable value
$name

# Display with Write-Host
Write-Host "Name: $name"

# Display with string formatting
"Name: {0}" -f $name
```

### Variable Cmdlets

```powershell
# Get all variables
Get-Variable

# Get specific variable
Get-Variable -Name name

# Create variable with cmdlet
New-Variable -Name myVar -Value "Hello"

# Set variable value
Set-Variable -Name myVar -Value "World"

# Remove variable
Remove-Variable -Name myVar

# Check if variable exists
Test-Path variable:\myVar
```

### Read-Only and Constant Variables
You can protect variables from being modified or deleted:

```powershell
# Read-only (can be removed with -Force)
New-Variable -Name "ReadOnlyVar" -Value "Don't change me" -Option ReadOnly

# Constant (cannot be changed or removed in current session)
New-Variable -Name "PI" -Value 3.14159 -Option Constant
```

### Variable Provider

Variables are also accessible through a provider:

```powershell
# Navigate to variable drive
Set-Location Variable:

# List all variables
Get-ChildItem

# View specific variable
Get-Item name
```

---

## 3. Data Types

### Common Data Types

| Type | Description | Example |
|------|-------------|---------|
| [string] | Text | "Hello World" |
| [char] | Single character | 'A' |
| [int] | Integer | 42 |
| [long] | Large integer | 1234567890 |
| [float] | Decimal | 3.14 |
| [double] | Double precision | 3.14159265359 |
| [decimal] | High precision | 3.14D |
| [bool] | Boolean | $true, $false |
| [byte] | Byte | 255 |
| [array] | Collection | @(1,2,3) |
| [hashtable] | Key-value pairs | @{} |
| [pscustomobject] | Structured data | [pscustomobject]@{Name="John"} |
| [xml] | XML data | [xml]"<root><node/></root>" |

### String Types

#### Double-Quoted Strings
Support variable expansion, sub-expressions, and escape sequences:
```powershell
$name = "John"
$age = 30
Write-Host "Hello $name"      # Hello John
Write-Host "In 5 years, you will be $($age + 5)"  # Sub-expression: In 5 years, you will be 35

# Escaping special characters with backtick (`)
Write-Host "Price is `$100"   # Price is $100
Write-Host "Line 1`nLine 2"    # Newline
```

#### Single-Quoted Strings
Literal strings - no expansion:
```powershell
$name = "John"
Write-Host 'Hello $name'      # Hello $name
Write-Host 'Value: $age + 1'  # Value: $age + 1
```

#### Here-Strings
Multi-line strings:
```powershell
$text = @"
This is a here-string.
Variables work: $name
Sub-expressions work: $($name.ToUpper())
Lines are preserved.
"@

$text = @'
This is literal.
$name will not expand.
'@
```

### PSCustomObject
The modern way to store structured data in PowerShell:

```powershell
$server = [pscustomobject]@{
    Name = "Web01"
    IP = "192.168.1.10"
    Status = "Online"
}

# Access like a standard object
$server.Name
$server.Status = "Offline"
```

### Numbers

#### Integers
```powershell
$positive = 42
$negative = -10
$hex = 0xFF      # 255
$binary = 0b1010 # 10
```

#### Floating Point
```powershell
$decimal = 3.14
$scientific = 1.5e10
```

### Boolean

```powershell
$isEnabled = $true
$isDisabled = $false

# Boolean from comparison
$result = 10 -gt 5   # $true
```

### Arrays

Arrays store collections of items:

```powershell
# Create array
$colors = "Red", "Green", "Blue"
$colors = @("Red", "Green", "Blue")

# Empty array
$empty = @()

# Array with different types
$mixed = 1, "text", $true, 3.14

# Access by index
$colors[0]    # First element
$colors[-1]   # Last element
$colors[0..2] # Range
```

### Hashtables

Key-value pair collections:

```powershell
# Create hashtable
$person = @{
    Name = "John"
    Age = 30
    City = "New York"
}

# Access values
$person.Name
$person["Name"]
$person["Age"] = 31

# Add values
$person["Country"] = "USA"
$person.Status = "Active"
```

### [ordered] Hashtables

Preserve insertion order (PowerShell 3.0+):

```powershell
$person = [ordered]@{
    FirstName = "John"
    LastName = "Doe"
    Age = 30
}
```

---

## 4. Type Casting

### Explicit Type Casting

```powershell
# Cast to string
[string]$number = 42
$text = [string]42

# Cast to int
[int]$text = "42"
[int]"123"

# Cast to double
[double]42
[decimal]3.14
```

### Common Type Accelerators

| Accelerator | Full Type | Example |
|-------------|-----------|---------|
| [string] | System.String | [string]42 |
| [int] | System.Int32 | [int]"42" |
| [long] | System.Int64 | [long]42 |
| [double] | System.Double | [double]"3.14" |
| [bool] | System.Boolean | [bool]1 |
| [array] | System.Array | [array]42 |
| [hashtable] | System.Collections.Hashtable | [hashtable]@{} |
| [datetime] | System.DateTime | [datetime]"2024-01-01" |

### Type Conversion Methods

```powershell
# Using .NET methods
"42".ToInt32()
[Convert]::ToInt32("42")
[Convert]::ToDouble("3.14")

# Using Parse/TryParse
[int]::Parse("42")
[double]::Parse("3.14")

# Safe conversion with TryParse
$success = [int]::TryParse("abc", [ref]$result)
```

### Variable Types

PowerShell uses dynamic typing, but you can enforce types:

```powershell
# Strongly typed variable
[int]$count = 5
$count = "10"    # Automatically converted to 10

# With validation
[ValidateRange(0,100)][int]$percentage = 50
```

### Variable Validation Attributes
You can add validation rules to variables to ensure they contain valid data:

```powershell
[ValidateSet("Small", "Medium", "Large")][string]$size = "Medium"
[ValidateRange(1, 100)][int]$percent = 50
[ValidateNotNullOrEmpty()][string]$userName = "admin"
```

### Splatting
Splatting allows you to pass a collection of parameter values to a command as a single unit. It makes scripts cleaner and easier to read.

#### Splatting with Hashtables (Named Parameters)
```powershell
$params = @{
    Path        = "C:\Test\Log.txt"
    Value       = "New log entry"
    Encoding    = "UTF8"
    Force       = $true
}

# Use @ instead of $ to splat
Add-Content @params
```

#### Splatting with Arrays (Positional Parameters)
```powershell
$args = "C:\Test\File.txt", "C:\Destination\"
Copy-Item @args
```

---

## 5. Automatic Variables

Automatic variables contain PowerShell state information:

### Common Automatic Variables

| Variable | Description |
|----------|-------------|
| `$_` | Current object in pipeline |
| `$PSVersionTable` | PowerShell version info |
| `$null` | Null value |
| `$true` | Boolean true |
| `$false` | Boolean false |
| `$HOME` | User home directory |
| `$PWD` | Current directory |
| `$env:name` | Environment variables |
| `$Error` | Error collection |
| `$LASTEXITCODE` | Last process exit code |

### The Pipeline Variable `$_`

Used to reference current object:

```powershell
# In pipeline
Get-Process | Where-Object { $_.CPU -gt 100 }
Get-Service | ForEach-Object { $_.Name.ToUpper() }

# In script blocks
1..5 | ForEach-Object { $_ * 2 }
```

### Null Handling

```powershell
# Null value
$null

# Check for null
if ($value -eq $null) { "Null" }

# Null coalescing (PowerShell 7+)
$result = $value ?? "default"

# Null conditional (PowerShell 7+)
$result = $value?.Property
```

### Environment Variables

```powershell
$env:USERNAME
$env:COMPUTERNAME
$env:PATH
$env:PROCESSOR_ARCHITECTURE
```

---

## 6. Variable Operations

### Arithmetic Operations

```powershell
$a = 10
$b = 3

$a + $b    # 13
$a - $b    # 7
$a * $b    # 30
$a / $b    # 3.333...
$a % $b    # 1 (modulo)
```

### String Operations

```powershell
# Concatenation
"Hello " + "World"
$first + " " + $last

# Repetition
"-" * 20

# String methods
"hello".ToUpper()           # HELLO
"hello".Length               # 5
"hello".Substring(0, 2)     # he
"hello".Replace("l", "r")   # herro
```

### Comparison Operations

```powershell
# Equality
10 -eq 10    # $true
"abc" -eq "ABC"  # $false (case-sensitive)
"abc" -ieq "ABC" # $true (case-insensitive)

# Inequality
10 -ne 5     # $true

# Greater/Less than
10 -gt 5     # $true
10 -lt 20    # $true
10 -ge 10    # $true
10 -le 10    # $true

# Like (wildcard)
"file.txt" -like "*.txt"    # $true
"file.txt" -notlike "*.log" # $true

# Match (regex)
"abc123" -match "\d+"      # $true
```

### Logical Operations

```powershell
# AND
($true -and $false)    # $false
($true -and $true)     # $true

# OR
($true -or $false)     # $true
($false -or $false)    # $false

# NOT
-not $true             # $false
!$false                # $true

# XOR
$true -xor $false      # $true
$true -xor $true      # $false
```

---

## 7. Variable Scope

### Scope Types

| Scope | Description |
|-------|-------------|
| Global | Available everywhere |
| Script | Available in current script |
| Local | Available in current scope |
| Private | Hidden from child scopes |

### Working with Scopes

```powershell
# Create global variable
$Global:counter = 0

# Create script variable
$Script:config = "value"

# Access parent scope
$Local:parentVar

# Private variable
$Private:hidden = "secret"
```

### Scope Example

```powershell
function Test-Scope {
    $localVar = "Local"
    $Global:globalVar = "Global"

    Write-Host "Inside function:"
    Write-Host "  Local: $localVar"
    Write-Host "  Global: $Global:globalVar"
}

Test-Scope

Write-Host "`nOutside function:"
Write-Host "  Global: $globalVar"
# Write-Host "  Local: $localVar"  # Error - not visible
```

### Using Scope Modifier

```powershell
# Prefer $script: over $global:
$script:config = "value"

# Read environment variable
$env:PATH

# Create new environment variable
$env:MyVar = "Value"
```

---

## Module Summary

### Key Takeaways

1. **Variables** start with `$` and hold values
2. **Data types** include strings, numbers, booleans, arrays, and hashtables
3. **Type casting** converts between types
4. **Automatic variables** provide PowerShell state
5. **Scope** controls variable visibility

### Commands Learned

| Command | Description |
|---------|-------------|
| `Get-Variable` | List/get variables |
| `New-Variable` | Create variable |
| `Set-Variable` | Set variable value |
| `Remove-Variable` | Delete variable |
| `Test-Path variable:\` | Check if variable exists |

---

## Exercises

### Exercise 1: Variable Basics
Create variables for:
1. Your name
2. Your age
3. A boolean for "isStudent"
4. Display all values

### Exercise 2: Data Types
Create and display:
1. A string with your favorite quote
2. An integer array of 5 numbers
3. A hashtable with 3 key-value pairs
4. Calculate the sum of the array

### Exercise 3: Type Casting
```powershell
# Convert these and note the results:
[string]42
[int]"123"
[bool]0
[bool]1
[int]$true
```

### Exercise 4: String Operations
```powershell
$text = "PowerShell is powerful"

# Find the length
# Convert to uppercase
# Replace "PowerShell" with "PS"
# Check if contains "shell"
```

### Exercise 5: Array Operations
```powershell
$numbers = 10, 20, 30, 40, 50

# Get first element
# Get last element
# Get first three elements
# Add new number
# Find index of 30
```

### Exercise 6: Hashtable Operations
```powershell
$config = @{
    Server = "localhost"
    Port = 8080
    Timeout = 30
}

# Add new key
# Update existing value
# List all keys
# Check if key exists
```

### Exercise 7: Challenge
Create a script that:
1. Stores user information in a hashtable
2. Calculates age from birth year
3. Formats output as a report
4. Demonstrates different variable scopes

---

## Additional Resources

### Official Documentation
- [about_Variables](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_variables)
- [about_Automatic_Variables](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_automatic_variables)

### Previous Module
[Module 3: Working with Providers and Drives](../03-providers-drives/README.md)

### Next Module
[Module 5: Operators and Expressions](../05-operators/README.md)
