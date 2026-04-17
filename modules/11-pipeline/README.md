# Module 11: The Pipeline

## Learning Objectives
By the end of this module, you will:
- Understand how the pipeline works
- Use pipeline cmdlets effectively
- Create custom pipeline output
- Use pipeline parameters
- Optimize pipeline performance

## Table of Contents
1. [Pipeline Overview](#1-pipeline-overview)
2. [Pipeline Cmdlets](#2-pipeline-cmdlets)
3. [Where-Object](#3-where-object)
4. [Select-Object](#4-select-object)
5. [Sort-Object](#5-sort-object)
6. [ForEach-Object](#6-foreach-object)
7. [Measure-Object](#7-measure-object)
8. [Format-* Cmdlets](#8-format--cmdlets)
9. [Exercises](#exercises)

---

## 1. Pipeline Overview

### What is the Pipeline?

The pipeline allows chaining cmdlets together, where output from one becomes input to the next:

```powershell
# Without pipeline
$processes = Get-Process
$sorted = Sort-Object $processes CPU
$top5 = Select-Object $sorted -First 5

# With pipeline
Get-Process | Sort-Object CPU | Select-Object -First 5
```

### How Pipeline Works

```
Cmdlet1 -> Output Objects -> Cmdlet2 -> Output Objects -> Cmdlet3
```

Each cmdlet receives objects from the previous one.

### Object vs Text

PowerShell passes **objects**, not text:

```powershell
# This returns Process objects
Get-Process notepad

# This returns the Name property of each object
Get-Process | Select-Object Name

# This returns text
Get-Process | Select-Object Name | Out-File file.txt
```

---

## 2. Pipeline Cmdlets

### Core Pipeline Cmdlets

| Cmdlet | Purpose |
|--------|---------|
| `Where-Object` | Filter objects |
| `Select-Object` | Select properties/objects |
| `Sort-Object` | Sort objects |
| `ForEach-Object` | Process each object |
| `Measure-Object` | Calculate statistics |
| `Group-Object` | Group objects |
| `Format-*` | Format output |

---

## 3. Where-Object

### Basic Filtering

```powershell
# Filter processes by CPU usage
Get-Process | Where-Object { $_.CPU -gt 100 }

# Filter with comparison
Get-Service | Where-Object { $_.Status -eq "Running" }

# Shorthand syntax (PowerShell 3.0+)
Get-Service | Where-Object Status -eq "Running"
```

### Comparison Operators in Where

```powershell
# Greater than
Get-Process | Where-Object CPU -gt 100

# Less than
Get-Process | Where-Object WorkingSet -lt 50MB

# String matching
Get-Process | Where-Object Name -like "*notepad*"

# Regex
Get-Process | Where-Object Name -match "note"

# In list
Get-Process | Where-Object Name -in @("notepad", "calc")
```

### Complex Filters

```powershell
# Multiple conditions
Get-Process | Where-Object {
    $_.CPU -gt 50 -and $_.WorkingSet -gt 100MB
}

# OR condition
Get-Service | Where-Object {
    $_.Status -eq "Running" -or $_.Status -eq "Stopped"
}

# NOT condition
Get-Service | Where-Object { -not $_.CanStop }
```

### Performance Tips

```powershell
# Filter early (before expensive operations)
# Good
Get-Process | Where-Object Name -eq "notepad" | Stop-Process

# Bad
Get-Process | Stop-Process | Where-Object Name -eq "notepad"
```

---

## 4. Select-Object

### Select Properties

```powershell
# Select specific properties
Get-Process | Select-Object Name, Id, CPU

# Select with aliases
Get-Process | Select-Object @{N='ProcessName';E={$_.Name}}, Id

# Exclude properties
Get-Process | Select-Object * -ExcludeProperty CPU, WorkingSet
```

### Select Objects

```powershell
# First N objects
Get-Process | Select-Object -First 5

# Last N objects
Get-Process | Select-Object -Last 5

# Skip N objects
Get-Process | Select-Object -Skip 5

# Range
Get-Process | Select-Object -Index 0, 2, 4
```

### Unique and Last

```powershell
# Unique values
Get-Process | Select-Object Company -Unique

# Unique objects
Get-Process | Select-Object Name -Unique
```

### Expand Properties

```powershell
# Expand a collection property
Get-Service | Select-Object -First 1 | Select-Object -ExpandProperty DependentServices

# This returns service objects, not property values
```

---

## 5. Sort-Object

### Basic Sorting

```powershell
# Sort ascending (default)
Get-Process | Sort-Object CPU

# Sort descending
Get-Process | Sort-Object CPU -Descending

# Sort by multiple properties
Get-Process | Sort-Object Company, Name
```

### Sorting Examples

```powershell
# Sort services by status then name
Get-Service | Sort-Object Status, DisplayName

# Case-insensitive sort
Get-Process | Sort-Object Name -CaseSensitive

# Numeric sort on string values
"10", "2", "1", "20" | Sort-Object { [int]$_ }
```

### Sort with Calculated Property

```powershell
# Sort by length
Get-ChildItem | Sort-Object @{E={$_.Name.Length}}

# Sort by date
Get-ChildItem | Sort-Object LastWriteTime -Descending
```

---

## 6. ForEach-Object

### Basic ForEach

```powershell
# Simple operation
1..5 | ForEach-Object { $_ * 2 }

# Process each process
Get-Process | ForEach-Object {
    Write-Host "Processing $($_.Name)"
}

# Calculate values
Get-Process | ForEach-Object {
    [PSCustomObject]@{
        Name = $_.Name
        CPUHours = [math]::Round($_.CPU / 3600, 2)
    }
}
```

### ForEach with Begin/Process/End

```powershell
Get-Process | ForEach-Object -Begin {
    $total = 0
} -Process {
    $total += $_.CPU
} -End {
    Write-Host "Total CPU: $total"
}
```

### ForEach Method

```powershell
# .ForEach() method (PowerShell 4.0+)
(1..5).ForEach({ $_ * 2 })

# Property access
(Get-Process).ForEach('Name')

# When scriptblock is single expression
(1..5).ForEach({ $_ * 2 })
```

---

## 7. Measure-Object

### Basic Calculations

```powershell
# Count
Get-Process | Measure-Object

# Count with property
Get-Process | Measure-Object -Property WorkingSet

# Sum
Get-Process | Measure-Object -Property WorkingSet -Sum

# Average
Get-Process | Measure-Object -Property CPU -Average
```

### Multiple Calculations

```powershell
Get-Process | Measure-Object -Property CPU, WorkingSet -Sum -Average -Maximum -Minimum
```

### Advanced Measurement

```powershell
# Count characters in text
"Hello World" | Measure-Object -Character

# Count words
"This is a test" | Measure-Object -Word -Character

# Count lines
Get-Content C:\file.txt | Measure-Object -Line
```

### Group and Measure

```powershell
# Measure within groups
Get-Process | Group-Object Company | ForEach-Object {
    [PSCustomObject]@{
        Company = $_.Name
        Count = $_.Count
        TotalCPU = ($_.Group | Measure-Object -Property CPU -Sum).Sum
    }
}
```

---

## 8. Group-Object

### Basic Grouping

```powershell
# Group by property
Get-Process | Group-Object Company

# Group by calculated property
Get-Process | Group-Object { $_.Name[0] }
```

### Grouping Examples

```powershell
# Group services by status
Get-Service | Group-Object Status

# Group files by extension
Get-ChildItem | Group-Object Extension

# Group and display
Get-Service | Group-Object Status | Format-Table Name, Count -AutoSize
```

### Group with Calculations

```powershell
Get-Process | Group-Object Name |
    Where-Object Count -gt 1 |
    ForEach-Object {
        [PSCustomObject]@{
            Name = $_.Name
            Instances = $_.Count
            TotalMemory = ($_.Group | Measure-Object WorkingSet -Sum).Sum
        }
    }
```

---

## 9. Format-* Cmdlets

### Format-Table

```powershell
# Basic
Get-Process | Format-Table Name, Id, CPU

# Auto-size columns
Get-Process | Format-Table Name, Id, CPU -AutoSize

# Group by property
Get-Service | Format-Table -GroupBy Status
```

### Format-List

```powershell
# Show all properties
Get-Process | Select-Object -First 1 | Format-List *

# Specific properties
Get-Service | Select-Object -First 1 | Format-List Name, Status, StartType
```

### Format-Wide

```powershell
# Single property per line
Get-Process | Format-Wide Name

# Multiple columns
Get-Process | Format-Wide Name -Column 3
```

### Format-Custom

```powershell
# Custom view
Get-Date | Format-Custom

# Custom depth
Get-Process | Select-Object -First 1 | Format-Custom -Depth 2
```

### Output cmdlets

```powershell
# Out-Host (default)
Get-Process | Out-Host

# Out-File
Get-Process | Out-File C:\processes.txt

# Out-Null
Get-Process | Out-Null

# Out-String
Get-Process | Select-Object -First 1 | Out-String

# Out-Printer
Get-Process | Out-Printer -Name "PrinterName"
```

---

## Module Summary

### Key Takeaways

1. **Pipeline** chains cmdlets together
2. **Where-Object** filters objects
3. **Select-Object** picks properties/objects
4. **Sort-Object** orders objects
5. **ForEach-Object** processes each object
6. **Measure-Object** calculates statistics
7. **Format-* cmdlets** control display

### Cmdlet Reference

| Cmdlet | Alias | Purpose |
|--------|-------|---------|
| `Where-Object` | `where`, `?` | Filter |
| `Select-Object` | `select` | Choose |
| `Sort-Object` | `sort` | Order |
| `ForEach-Object` | `foreach`, `%` | Process |
| `Measure-Object` | `measure` | Calculate |
| `Group-Object` | `group` | Group |

---

## Exercises

### Exercise 1: Filter and Sort
```powershell
# From Get-Process:
# 1. Show processes using most memory
# 2. Show processes not owned by System
# 3. Sort by StartTime
```

### Exercise 2: Select and Calculate
```powershell
# 1. Select Name and CPU for top 10 CPU users
# 2. Calculate total memory of all processes
# 3. Get average handle count
```

### Exercise 3: Grouping
```powershell
# 1. Group services by status
# 2. Count processes by company
# 3. Find duplicate service names
```

### Exercise 4: Complex Pipeline
```powershell
# Create a pipeline that:
# 1. Gets all running services
# 2. Groups by start type
# 3. Counts each group
# 4. Shows results formatted
```

### Exercise 5: Custom Objects
```powershell
# Create custom objects with:
# 1. Process name
# 2. CPU percentage (rounded)
# 3. Memory in GB (rounded)
# 4. Is responding (Yes/No)
```

---

## Additional Resources

### Official Documentation
- [about_Pipelines](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_pipelines)

### Previous Module
[Module 10: Working with Files and Folders](../10-files-folders/README.md)

### Next Module
[Module 12: Working with Objects](../12-working-with-objects/README.md)
