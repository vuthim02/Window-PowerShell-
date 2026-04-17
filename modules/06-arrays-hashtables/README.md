# Module 6: Arrays and Hashtables

## Learning Objectives
By the end of this module, you will:
- Create and manipulate arrays
- Work with array methods and properties
- Create and use hashtables
- Use PSCustomObject effectively
- Perform common array operations
- Build complex data structures

## Table of Contents
1. [Arrays Overview](#1-arrays-overview)
2. [Array Operations](#2-array-operations)
3. [Array Methods](#3-array-methods)
4. [Hashtables](#4-hashtables)
5. [PSCustomObject](#5-pscustomobject)
6. [Nested Structures](#6-nested-structures)
7. [Common Patterns](#7-common-patterns)
8. [Exercises](#exercises)

---

## 1. Arrays Overview

### What is an Array?

An **array** is a data structure that stores a collection of items in a single variable. Each item is accessed by its index (position).

### Creating Arrays

```powershell
# Comma-separated values
$array = 1, 2, 3, 4, 5

# Array subexpression
$array = @(1, 2, 3, 4, 5)

# Range operator
$numbers = 1..10
$letters = "a".."z"

# Empty array
$empty = @()

# Single element array (note the comma)
$single = ,1
```

### Array Types

| Type | Description | Example |
|------|-------------|---------|
| Object[] | Can hold any type | @(1, "text", $true) |
| string[] | String array | @("a", "b", "c") |
| int[] | Integer array | @(1, 2, 3) |
| [array] | Generic | [array]$arr |

### Type Constraints

```powershell
# Strongly typed array
[int[]]$numbers = 1, 2, 3
$numbers = "text"  # Error - can't add string
```

---

## 2. Array Operations

### Accessing Elements

```powershell
$colors = "Red", "Green", "Blue", "Yellow"

# By index (0-based)
$colors[0]      # "Red"
$colors[1]      # "Green"
$colors[3]      # "Yellow"

# Negative index (from end)
$colors[-1]     # "Yellow"
$colors[-2]     # "Blue"

# Out of range returns nothing
$colors[10]     # $null
```

### Slicing Arrays

```powershell
# Range of indices
$arr = 0..10
$arr[2..5]       # 2, 3, 4, 5

# From start
$arr[0..3]       # First 4 elements

# To end
$arr[-3..-1]    # Last 3 elements

# Multiple indices
$arr[0, 2, 4]   # Elements at 0, 2, 4

# Skip elements
$arr[0..10..2]  # Every other element (0,2,4,6,8,10)
```

### Adding Elements

```powershell
$array = 1, 2, 3

# Using += (creates new array)
$array += 4       # 1, 2, 3, 4
$array += 5, 6    # 1, 2, 3, 4, 5, 6

# Using array addition
$array = 1, 2, 3 + 4, 5   # 1, 2, 3, 4, 5
```

### Removing Elements

```powershell
$array = 1, 2, 3, 4, 5

# By value
$array = $array -ne 3

# By index
$array = $array[0..1 + 3..4]

# Keep specific indices
$array = $array[0, 1, 4]

# Using Where-Object
$array = $array | Where-Object { $_ -ne 3 }
```

### Counting and Testing

```powershell
$array = 1, 2, 3

# Count elements
$array.Count         # 3
$array.Length        # 3

# Check if empty
$array.Count -eq 0
$null -eq $array     # $false (array exists)
@(1, 2) -eq $null    # $false

# Check if contains value
$array -contains 2   # $true
2 -in $array          # $true
```

---

## 3. Array Methods

### Common Methods

```powershell
$array = 1, 2, 3, 4, 5

# Get first/last elements
$array | Select-Object -First 2
$array | Select-Object -Last 2

# Find index of value
$array.IndexOf(3)     # 2
$array.LastIndexOf(3) # 2

# Reverse
$reversed = [array]::Reverse($array)

# Sort
$sorted = $array | Sort-Object

# Find methods
$array.GetType()
$array.PSObject.Methods | Select-Object Name
```

### Where-Object vs Array Method

```powershell
$array = 1, 2, 3, 4, 5, 6, 7, 8, 9, 10

# Filter - Where-Object (pipeline)
$evens = $array | Where-Object { $_ % 2 -eq 0 }

# Filter - Where() method (faster)
$evens = $array.Where({ $_ % 2 -eq 0 })

# Filter - First match
$first = $array.Where({ $_ -gt 5 })

# Filter - Skip
$skipped = $array.Where({ $_ % 2 -eq 0 }, 'SkipUntil', 2)
```

### ForEach-Object vs Array Method

```powershell
$array = 1, 2, 3, 4, 5

# Pipeline
$doubled = $array | ForEach-Object { $_ * 2 }

# ForEach() method
$doubled = $array.ForEach({ $_ * 2 })

# Direct method call
$doubled = $array.ForEach({ $_ * 2 })

# With Type
$doubled = $array.ForEach([int])
```

### Array Static Methods

```powershell
# Clear array
$array = 1, 2, 3
[array]::Clear($array)

# Resize array (rarely used)
$array = 1, 2, 3
[Array]::Resize([ref]$array, 5)

# Binary search (array must be sorted)
$sorted = 1, 2, 3, 4, 5
[Array]::BinarySearch($sorted, 3)  # Returns index 2
```

### Converting to Array

```powershell
# String to array
"one,two,three" -split ","
[regex]::Split("one,two,three", ",")

# Collection to array
$collection = @{a=1; b=2}.Keys
$array = @($collection)

# Ensure array (wrap if single item)
$item = Get-Process | Select-Object -First 1
$array = @($item)  # Always array
```

---

## 4. Hashtables

### What is a Hashtable?

A **hashtable** (also called dictionary or associative array) stores key-value pairs for fast lookup.

### Creating Hashtables

```powershell
# Basic hashtable
$person = @{
    Name = "John"
    Age = 30
    City = "New York"
}

# Empty hashtable
$empty = @{}

# Hashtable with different types
$mixed = @{
    Count = 42
    Active = $true
    Data = 1, 2, 3
}
```

### Accessing Hashtable Values

```powershell
$person = @{
    Name = "John"
    Age = 30
}

# Dot notation (preferred)
$person.Name       # "John"
$person.Age        # 30

# Bracket notation
$person["Name"]    # "John"
$person["Age"]     # 30

# Access with variable
$key = "Name"
$person.$key       # "John"
$person[$key]      # "John"
```

### Adding and Modifying

```powershell
$person = @{
    Name = "John"
    Age = 30
}

# Add new key
$person["Country"] = "USA"
$person.City = "New York"

# Modify existing
$person.Age = 31

# Remove key
$person.Remove("City")
$person.Remove("Country")

# Check if key exists
$person.ContainsKey("Name")    # $true
$person.ContainsValue("John")   # $true
```

### Hashtable Methods

```powershell
$person = @{Name="John"; Age=30}

# Keys and values
$person.Keys        # Name, Age
$person.Values      # John, 30
$person.GetEnumerator()

# Count
$person.Count       # 2

# Clear all
$person.Clear()
```

### Ordered Hashtables

Preserve insertion order (PowerShell 3.0+):

```powershell
# Ordered hashtable
$person = [ordered]@{
    FirstName = "John"
    LastName = "Doe"
    Age = 30
}

# Display order
$person | Format-Table Name, Value -AutoSize
```

### Hashtable Iteration

```powershell
$person = @{Name="John"; Age=30; City="NY"}

# Enumerate keys
foreach ($key in $person.Keys) {
    Write-Host "$key = $($person[$key])"
}

# Enumerate items
$person.GetEnumerator() | ForEach-Object {
    Write-Host "$($_.Key) = $($_.Value)"
}

# Pipeline
$person.GetEnumerator() | Where-Object { $_.Value -eq 30 }
```

### Hashtable as Switch/Lookup

```powershell
# Configuration lookup
$config = @{
    Dev = "dev.example.com"
    Test = "test.example.com"
    Prod = "prod.example.com"
}

$env = "Dev"
$config[$env]    # "dev.example.com"

# Color lookup
$colors = @{
    Error = "Red"
    Warning = "Yellow"
    Info = "Blue"
}
$colors["Error"]   # "Red"
```

### Advanced Hashtable Tricks

```powershell
# Splatting (covered in Functions module)
$params = @{
    Name = "John"
    Age = 30
}
New-Object @params

# Calculating totals
$prices = @{
    Item1 = 10.50
    Item2 = 5.25
    Item3 = 15.00
}
$total = ($prices.Values | Measure-Object -Sum).Sum

# Nested hashtables
$config = @{
    Database = @{
        Host = "localhost"
        Port = 1433
    }
}
$config.Database.Host  # "localhost"
```

---

## 5. PSCustomObject

### What is PSCustomObject?

A **PSCustomObject** is a custom PowerShell object created from a hashtable. Unlike hashtables, PSCustomObjects have properties and work better with formatting.

### Creating PSCustomObject

```powershell
# From hashtable
$person = [PSCustomObject]@{
    Name = "John"
    Age = 30
    City = "New York"
}

# Display
$person
$person | Format-List

# Access properties
$person.Name
$person.Age
```

### Adding Properties

```powershell
$person = [PSCustomObject]@{
    Name = "John"
    Age = 30
}

# Add property
$person | Add-Member -NotePropertyName "City" -NotePropertyValue "New York" -PassThru
$person.City = "Boston"  # Direct assignment also works

# Add calculated property
$person | Add-Member -MemberType ScriptProperty -Name "Greeting" -Value { "Hello, $($this.Name)!" }
```

### PSCustomObject vs Hashtable

| Feature | PSCustomObject | Hashtable |
|---------|----------------|-----------|
| Property access | Yes | Yes (bracket notation) |
| Pipeline support | Yes (excellent) | Limited |
| Formatting | Automatic | Manual |
| Export | CSV, JSON, etc. | JSON only |
| Sorting | Easy | Requires conversion |

### Converting Between Types

```powershell
# Hashtable to PSCustomObject
$hashtable = @{Name="John"; Age=30}
$object = [PSCustomObject]$hashtable

# PSCustomObject to hashtable
$object = [PSCustomObject]@{Name="John"; Age=30}
$hashtable = @{}
$object.PSObject.Properties | ForEach-Object { $hashtable[$_.Name] = $_.Value }
```

### Array of PSCustomObject

```powershell
# Collection of objects
$people = @(
    [PSCustomObject]@{Name="John"; Age=30}
    [PSCustomObject]@{Name="Jane"; Age=25}
    [PSCustomObject]@{Name="Bob"; Age=45}
)

# Display as table
$people | Format-Table -AutoSize

# Filter
$people | Where-Object Age -gt 30

# Sort
$people | Sort-Object Age

# Export
$people | Export-Csv -Path people.csv -NoTypeInformation
$people | ConvertTo-Json
```

---

## 6. Nested Structures

### Array of Arrays

```powershell
# Nested array
$matrix = @(
    @(1, 2, 3)
    @(4, 5, 6)
    @(7, 8, 9)
)

# Access
$matrix[0]        # @(1, 2, 3)
$matrix[0][0]     # 1
$matrix[1][2]     # 6

# Iterate
foreach ($row in $matrix) {
    foreach ($cell in $row) {
        Write-Host $cell
    }
}
```

### Array of Hashtables

```powershell
# Collection of configurations
$configs = @(
    @{
        Name = "Dev"
        Url = "dev.example.com"
        Color = "Blue"
    }
    @{
        Name = "Prod"
        Url = "prod.example.com"
        Color = "Green"
    }
)

# Access
$configs[0].Name
$configs[1].Url

# Convert to PSCustomObject
$configs | ForEach-Object { [PSCustomObject]$_ }
```

### Array of PSCustomObject

```powershell
# Query results-like structure
$results = @(
    [PSCustomObject]@{Server="S1"; CPU=45; Memory=70}
    [PSCustomObject]@{Server="S2"; CPU=80; Memory=90}
    [PSCustomObject]@{Server="S3"; CPU=20; Memory=50}
)

# Filter high resource usage
$results | Where-Object { $_.CPU -gt 50 -or $_.Memory -gt 80 }
```

### Complex Nested Structures

```powershell
# Organization structure
$org = @{
    Company = "Contoso"
    Departments = @(
        @{
            Name = "IT"
            HeadCount = 50
            Employees = @(
                @{Name="John"; Role="Engineer"}
                @{Name="Jane"; Role="Manager"}
            )
        }
        @{
            Name = "Sales"
            HeadCount = 30
            Employees = @(
                @{Name="Bob"; Role="Rep"}
            )
        }
    )
}

# Access
$org.Departments[0].Employees[0].Name  # "John"
```

---

## 7. Common Patterns

### Building Arrays Incrementally

```powershell
# Not efficient for large arrays
$results = @()
foreach ($i in 1..1000) {
    $results += $i  # Creates new array each time
}

# Better approach
$results = 1..1000

# Or use ArrayList (for very large)
$list = [System.Collections.ArrayList]::new()
foreach ($i in 1..1000) {
    [void]$list.Add($i)
}
```

### Filtering and Transforming

```powershell
$processes = Get-Process

# Filter and transform
$highCpu = $processes |
    Where-Object { $_.CPU -gt 10 } |
    Select-Object Name, @{N='CPU';E={$_.CPU}} |
    Sort-Object CPU -Descending

# Complex transformation
$data = @(
    @{First="John"; Last="Doe"}
    @{First="Jane"; Last="Smith"}
) | ForEach-Object {
    [PSCustomObject]@{
        FullName = "$($_.First) $($_.Last)"
        Initials = "$($_.First[0])$($_.Last[0])"
    }
}
```

### Grouping Data

```powershell
# Group by property
$services = Get-Service
$byStatus = $services | Group-Object Status

# Group with calculations
$processes = Get-Process
$byCompany = $processes | Group-Object Company -NoElement

# Nested grouping
$files = Get-ChildItem | Group-Object { $_.Extension -replace '\.', '' }
```

### Lookup Tables

```powershell
# Status code lookup
$statusCodes = @{
    200 = "OK"
    201 = "Created"
    400 = "Bad Request"
    401 = "Unauthorized"
    404 = "Not Found"
    500 = "Internal Server Error"
}

# Environment configuration
$config = @{
    Database = @{
        Dev = @{Server="dev.db"; User="dev_user"}
        Prod = @{Server="prod.db"; User="prod_user"}
    }
    Cache = @{
        Dev = @{Server="localhost"; Port=6379}
        Prod = @{Server="cache.prod"; Port=6380}
    }
}
```

### Data Validation

```powershell
# Required keys
function New-Config {
    param(
        [Parameter(Mandatory)]
        [hashtable]$Config
    )

    $required = @("Server", "Database")
    foreach ($key in $required) {
        if (-not $Config.ContainsKey($key)) {
            throw "Missing required key: $key"
        }
    }
}
```

---

## Module Summary

### Key Takeaways

1. **Arrays** store ordered collections with numeric indexing
2. **Hashtables** store key-value pairs for fast lookup
3. **PSCustomObject** combines hashtable ease with object functionality
4. **Arrays are immutable** - use `+=` sparingly for large collections
5. **Nested structures** allow complex data modeling

### Key Commands

| Command | Description |
|---------|-------------|
| `@()` | Create array |
| `@{}` | Create hashtable |
| `[PSCustomObject]` | Convert to object |
| `.Count` | Array length |
| `.Keys` / `.Values` | Hashtable access |
| `Where-Object` | Filter collection |
| `ForEach-Object` | Transform collection |
| `Group-Object` | Group by property |

---

## Exercises

### Exercise 1: Array Basics
```powershell
# 1. Create array with numbers 1-10
# 2. Get first 3 and last 3 elements
# 3. Find index of number 7
# 4. Add number 11 and 12
# 5. Remove number 5
```

### Exercise 2: Array Filtering
```powershell
$names = "John", "Jane", "Bob", "Alice", "Charlie", "Diana"

# 1. Find names starting with J
# 2. Find names longer than 4 characters
# 3. Get all names except Bob and Alice
```

### Exercise 3: Hashtable Operations
```powershell
$server = @{
    Hostname = "server01"
    IP = "192.168.1.100"
    OS = "Windows Server 2022"
    CPU = 8
    RAM = 32
}

# 1. Add a new property (Role)
# 2. Update RAM to 64
# 3. List all keys
# 4. Check if it has a "Status" key
```

### Exercise 4: PSCustomObject
```powershell
# Create an array of PSCustomObject for:
# - 3 servers with Hostname, IP, Status
# - Display as table
# - Filter to only "Running" servers
# - Export to CSV
```

### Exercise 5: Nested Structures
Create a structure for:
```powershell
# Library system with:
# - 2 authors
# - Each author has 2 books
# - Each book has Title and Year
# - Display all book titles
```

### Exercise 6: Data Transformation
```powershell
# Transform this CSV-style data:
$csv = @(
    @{first="John"; last="Doe"; age=30}
    @{first="Jane"; last="Smith"; age=25}
)

# Into:
# FullName | UpperName | BirthYear
# John Doe | JOHN DOE | 1994
# Jane Smith | JANE SMITH | 1999
```

---

## Additional Resources

### Official Documentation
- [about_Arrays](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_arrays)
- [about_Hashtables](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_hashtables)

### Previous Module
[Module 5: Operators and Expressions](../05-operators/README.md)

### Next Module
[Module 7: Control Flow and Loops](../07-control-flow/README.md)
