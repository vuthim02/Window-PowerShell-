# Module 12: Working with Objects

## Learning Objectives
By the end of this module, you will:
- Understand .NET objects in PowerShell
- Create and manipulate objects
- Use Get-Member to explore objects
- Work with object methods
- Build complex object structures

## Table of Contents
1. [Understanding Objects](#1-understanding-objects)
2. [Getting Object Members](#2-getting-object-members)
3. [Creating Objects](#3-creating-objects)
4. [Object Methods](#4-object-methods)
5. [Working with Properties](#5-working-with-properties)
6. [Type Accelerators](#6-type-accelerators)
7. [Exercises](#exercises)

---

## 1. Understanding Objects

### What are Objects?

PowerShell works with **.NET objects**, not plain text. Objects have:
- **Properties** - Data (like a noun)
- **Methods** - Actions (like a verb)

```powershell
# This is a Process object with properties and methods
$proc = Get-Process | Select-Object -First 1
$proc.GetType()
$proc | Get-Member
```

### Object vs Text

```powershell
# Text output
Get-Date
# Output: Thursday, April 17, 2025 10:30:00 AM

# Object output (what you see is a formatted view)
Get-Date | Get-Member
# Shows all properties and methods
```

### Common Object Types

| Type | Description | Example |
|------|-------------|---------|
| Process | Running process | Get-Process |
| Service | Windows service | Get-Service |
| FileInfo | File/directory | Get-Item |
| String | Text | "Hello" |
| DateTime | Date and time | Get-Date |
| Array | Collection | @(1,2,3) |
| Hashtable | Key-value pairs | @{} |
| PSCustomObject | Custom object | New-Object |

---

## 2. Getting Object Members

### Get-Member

Explore object properties and methods:

```powershell
# Get all members
Get-Process | Get-Member

# Get specific member types
Get-Process | Get-Member -MemberType Properties
Get-Process | Get-Member -MemberType Methods

# Get members of specific type
Get-Date | Get-Member -MemberType Property
```

### Member Types

| Type | Description |
|------|-------------|
| NoteProperty | Static property |
| ScriptProperty | Calculated property |
| Method | Object action |
| ScriptMethod | PowerShell method |
| AliasProperty | Another name for property |

### Examples

```powershell
# View DateTime members
Get-Date | Get-Member | Select-Object Name, MemberType

# View String methods
"hello" | Get-Member

# View Array methods
@(1, 2, 3) | Get-Member
```

---

## 3. Creating Objects

### New-Object

```powershell
# Basic object
$obj = New-Object PSCustomObject

# With properties
$person = New-Object PSObject -Property @{
    Name = "John"
    Age = 30
}

# .NET object
$date = New-Object System.DateTime 2024, 12, 25
```

### PSCustomObject

```powershell
# Preferred method
$person = [PSCustomObject]@{
    Name = "John"
    Age = 30
    Email = "john@example.com"
}

# Access properties
$person.Name
$person.Age = 31
```

### Adding Members

```powershell
$person = [PSCustomObject]@{
    Name = "John"
    Age = 30
}

# Add property
$person | Add-Member -NotePropertyName "City" -NotePropertyValue "NY" -PassThru

# Add calculated property
$person | Add-Member -MemberType ScriptProperty -Name "Greeting" -Value { "Hello, $($this.Name)!" } -PassThru

# Add method
$person | Add-Member -MemberType ScriptMethod -Name "Introduce" -Value { "I'm $($this.Name)" } -PassThru
```

---

## 4. Object Methods

### Calling Methods

```powershell
# String methods
"hello".ToUpper()
"hello world".Split(" ")
"12345".Length

# DateTime methods
$date = Get-Date
$date.AddDays(7)
$date.ToString("yyyy-MM-dd")

# Array methods
$arr = 1..5
$arr.Count
$arr.Contains(3)
$arr.IndexOf(4)
```

### Method Examples

```powershell
# String manipulation
$text = "  Hello World  "
$text.Trim()
$text.ToLower()
$text.Replace("World", "PowerShell")

# Date manipulation
$date = Get-Date
$date.AddHours(5)
$date.AddMonths(3)
$date.ToUniversalTime()
```

### Static Methods

```powershell
# Math methods
[Math]::Pow(2, 8)    # 256
[Math]::Sqrt(144)    # 12
[Math]::Max(5, 10)   # 10
[Math]::Round(3.5)   # 4

# String methods
[System.String]::IsNullOrEmpty("")
[System.String]::Concat("a", "b", "c")

# Environment
[System.Environment]::GetFolderPath("Desktop")
[System.Environment]::OSVersion
```

---

## 5. Working with Properties

### Property Access

```powershell
# Dot notation
$obj.Property

# Bracket notation
$obj["Property"]

# With variable
$name = "Property"
$obj.$name
```

### Calculated Properties

```powershell
# Select with calculation
Get-Process | Select-Object Name,
    @{N='MemoryMB';E={[math]::Round($_.WorkingSet / 1MB, 2)}},
    @{N='CPUHours';E={[math]::Round($_.CPU / 3600, 2)}}
```

### Property Binding

```powershell
# Get as hashtable
$hash = @{}
$obj.PSObject.Properties | ForEach-Object {
    $hash[$_.Name] = $_.Value
}
```

---

## 6. Type Accelerators

### Common Accelerators

```powershell
# Object creation
[PSCustomObject]@{Name="John"}
[DateTime]"2024-01-01"
[Guid]::NewGuid()
[Version]"1.2.3"
```

### Type Examples

```powershell
# String
[string]$num = 42
[int]"123"
[double]"3.14"

# Arrays
[int[]]$nums = 1, 2, 3
[string[]]$names = "John", "Jane"

# Collections
[System.Collections.ArrayList]::new()
[System.Collections.Generic.List[int]]::new()
```

---

## Exercises

### Exercise 1: Explore Objects
```powershell
# Explore the object returned by Get-Date
# List all properties
# List all methods
# Call 3 different methods
```

### Exercise 2: Create Custom Object
```powershell
# Create a server object with:
# - Name
# - IP
# - CPU cores
# - RAM GB
# - Calculate total value
```

### Exercise 3: Object Pipeline
```powershell
# Create 5 objects
# Sort by a property
# Filter objects
# Export to CSV
```

---

## Additional Resources

### Official Documentation
- [about_Object](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_objects)

### Previous Module
[Module 11: The Pipeline](../11-pipeline/README.md)

### Next Module
[Module 13: Modules and Snap-ins](../13-modules/README.md)
