# Module 10: Working with Files and Folders

## Learning Objectives
By the end of this module, you will:
- Read and write files
- Work with CSV, JSON, and XML
- Parse log files
- Manage file attributes
- Work with paths
- Use file comparison

## Table of Contents
1. [Reading Files](#1-reading-files)
2. [Writing Files](#2-writing-files)
3. [Working with CSV](#3-working-with-csv)
4. [Working with JSON](#4-working-with-json)
5. [Working with XML](#5-working-with-xml)
6. [File Attributes](#6-file-attributes)
7. [Path Operations](#7-path-operations)
8. [Exercises](#exercises)

---

## 1. Reading Files

### Get-Content

Basic file reading:

```powershell
# Read entire file
Get-Content C:\file.txt

# Read with encoding
Get-Content C:\file.txt -Encoding UTF8

# Read first N lines
Get-Content C:\file.txt -TotalCount 10

# Read last N lines
Get-Content C:\file.txt -Tail 10

# Read as array of strings
$lines = Get-Content C:\file.txt
$lines[0]  # First line
$lines[-1] # Last line
```

### Reading with Pipeline

```powershell
# Find lines containing text
Get-Content C:\log.txt | Select-String "Error"

# Count lines
(Get-Content C:\file.txt).Count

# Find specific patterns
Get-Content C:\log.txt | Select-String -Pattern "Exception|Error" -Context 2
```

### Large File Handling

```powershell
# Stream reading (memory efficient)
Get-Content C:\largefile.txt -ReadCount 1000 -PipelineVariable line |
    ForEach-Object {
        # Process each line
        if ($line -match "pattern") {
            $line
        }
    }

# Using -Tail for large files
Get-Content C:\huge.log -Tail 100
```

### Reading Binary Files

```powershell
# Get bytes
$bytes = [System.IO.File]::ReadAllBytes("C:\file.bin")

# Read as base64
$base64 = [Convert]::ToBase64String($bytes)

# Read binary in chunks
$stream = [System.IO.File]::OpenRead("C:\file.bin")
$buffer = New-Object byte[] 1024
$stream.Read($buffer, 0, 1024)
$stream.Close()
```

---

## 2. Writing Files

### Set-Content and Out-File

```powershell
# Write to file (overwrite)
Set-Content C:\output.txt -Value "Hello World"

# Write multiple lines
$lines = "Line 1", "Line 2", "Line 3"
Set-Content C:\output.txt -Value $lines

# Use Out-File
Get-Process | Out-File C:\processes.txt

# With encoding
Get-Process | Out-File C:\processes.txt -Encoding UTF8
```

### Add-Content

Append to existing file:

```powershell
# Add to file
Add-Content C:\log.txt -Value "New entry"

# Add with timestamp
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content C:\log.txt -Value "[$timestamp] Script executed"
```

### File Encoding

| Encoding | Use Case |
|----------|-----------|
| ASCII | Legacy systems |
| UTF8 | Default, cross-platform |
| Unicode | Windows-specific |
| UTF8BOM | With BOM marker |
| Default | System default |

```powershell
# Specify encoding
Set-Content C:\file.txt -Value "Text" -Encoding UTF8

# Detect encoding
[System.IO.File]::ReadAllText("C:\file.txt")
```

### File Comparison

```powershell
# Compare files
Compare-Object (Get-Content file1.txt) (Get-Content file2.txt)

# Compare with detail
Compare-Object (Get-Content file1.txt) (Get-Content file2.txt) -IncludeEqual
```

---

## 3. Working with CSV

### Export-Csv

```powershell
# Basic export
Get-Process | Export-Csv C:\processes.csv -NoTypeInformation

# With delimiter
Get-Process | Export-Csv C:\processes.csv -Delimiter "," -NoTypeInformation

# Append to CSV
Get-Service | Export-Csv C:\services.csv -Append -NoTypeInformation
```

### Import-Csv

```powershell
# Basic import
$data = Import-Csv C:\processes.csv

# View data
$data | Select-Object -First 5

# Access columns
$data[0].Name
$data[0].CPU
```

### Working with CSV Data

```powershell
# Filter imported data
$services = Import-Csv C:\services.csv
$services | Where-Object Status -eq "Running"

# Sort imported data
$services | Sort-Object Name

# Modify and export
$services | Where-Object { $_.Status -eq "Running" } |
    Export-Csv C:\running_services.csv -NoTypeInformation
```

### Custom Objects to CSV

```powershell
# Create custom data
$people = @(
    [PSCustomObject]@{Name="John"; Age=30; City="NY"}
    [PSCustomObject]@{Name="Jane"; Age=25; City="LA"}
    [PSCustomObject]@{Name="Bob"; Age=35; City="NY"}
)

# Export to CSV
$people | Export-Csv C:\people.csv -NoTypeInformation

# Import and verify
$imported = Import-Csv C:\people.csv
$imported | Format-Table
```

### CSV Headers

```powershell
# Import with custom headers
$data = Import-Csv C:\file.csv -Header "Col1", "Col2", "Col3"

# Map headers
$data = Import-Csv C:\file.csv |
    Select-Object @{N="First";E={$_."First Name"}},
                  @{N="Last";E={$_."Last Name"}}
```

---

## 4. Working with JSON

### ConvertTo-Json

```powershell
# Convert object to JSON
$person = [PSCustomObject]@{
    Name = "John"
    Age = 30
    Skills = @("PowerShell", "C#")
}
$person | ConvertTo-Json

# Convert to file
$person | ConvertTo-Json | Set-Content C:\person.json

# Pretty print
$person | ConvertTo-Json -Depth 5 | Set-Content C:\person.json
```

### ConvertFrom-Json

```powershell
# Read JSON file
$json = Get-Content C:\person.json -Raw | ConvertFrom-Json

# Access properties
$json.Name
$json.Age
$json.Skills[0]
```

### Working with Arrays

```powershell
# JSON array
$json = '["Apple", "Banana", "Cherry"]' | ConvertFrom-Json
$json[0]  # Apple

# JSON object array
$json = '[
    {"Name": "John", "Age": 30},
    {"Name": "Jane", "Age": 25}
]' | ConvertFrom-Json
$json | ForEach-Object { $_.Name }
```

### Nested Objects

```powershell
# Nested JSON
$json = '{
    "User": {
        "Name": "John",
        "Contact": {
            "Email": "john@example.com",
            "Phone": "555-1234"
        }
    }
}' | ConvertFrom-Json

$json.User.Name
$json.User.Contact.Email
```

### API Response Handling

```powershell
# Call API and parse JSON
$response = Invoke-RestMethod -Uri "https://api.example.com/users"
$response.data | Select-Object name, email

# With authentication
$headers = @{
    "Authorization" = "Bearer $token"
}
$response = Invoke-RestMethod -Uri "https://api.example.com/data" -Headers $headers
```

---

## 5. Working with XML

### Reading XML

```powershell
# Load XML file
[xml]$xml = Get-Content C:\config.xml

# Access elements
$xml.config.setting[0].name
$xml.config.setting[0].value

# Navigate structure
$xml.SelectNodes("//setting[@name='debug']")
```

### Writing XML

```powershell
# Create XML document
$xml = New-Object System.Xml.XmlDocument
$xml.LoadXml(@"
<?xml version="1.0"?>
<config>
    <setting name="debug" value="true"/>
    <setting name="timeout" value="30"/>
</config>
"@)

# Save to file
$xml.Save("C:\config.xml")
```

### Using Select-Xml

```powershell
# Find elements
$xml = [xml]@"
<users>
    <user role="admin">
        <name>John</name>
    </user>
    <user role="user">
        <name>Jane</name>
    </user>
</users>
"@

# XPath queries
$xml.SelectNodes("//user[@role='admin']")
$xml.SelectNodes("//user/name[.='John']")
```

### Export-Clixml

PowerShell's XML format:

```powershell
# Export to XML
$obj = [PSCustomObject]@{Name="John"; Age=30}
$obj | Export-Clixml C:\object.xml

# Import from XML
$imported = Import-Clixml C:\object.xml
```

---

## 6. File Attributes

### Getting File Attributes

```powershell
# Get file info
$file = Get-Item C:\file.txt

# Common properties
$file.Attributes
$file.CreationTime
$file.LastWriteTime
$file.LastAccessTime
$file.Length
$file.Extension
$file.Name
$file.FullName
```

### File Attribute Properties

```powershell
# Check specific attributes
$file.Attributes -band [System.IO.FileAttributes]::Hidden
$file.Attributes -band [System.IO.FileAttributes]::ReadOnly
$file.Attributes -band [System.IO.FileAttributes]::System
```

### Setting File Attributes

```powershell
# Set hidden attribute
Set-ItemProperty C:\file.txt -Name Attributes -Value Hidden

# Set multiple attributes
Set-ItemProperty C:\file.txt -Name Attributes -Value ("Hidden", "ReadOnly")

# Add to existing
$attrs = (Get-Item C:\file.txt).Attributes
$attrs = $attrs -bor [System.IO.FileAttributes]::Hidden
(Get-Item C:\file.txt).Attributes = $attrs
```

### Hidden and System Files

```powershell
# Show hidden files
Get-ChildItem -Force

# Get only hidden files
Get-ChildItem -Force | Where-Object { $_.Attributes -band "Hidden" }

# Get only system files
Get-ChildItem -Force | Where-Object { $_.Attributes -band "System" }
```

### Timestamps

```powershell
# Change creation time
(Get-Item C:\file.txt).CreationTime = "2024-01-01"

# Change last write time
(Get-Item C:\file.txt).LastWriteTime = Get-Date

# Change last access time
(Get-Item C:\file.txt).LastAccessTime = Get-Date
```

---

## 7. Path Operations

### Path cmdlets

```powershell
# Join paths
Join-Path C:\Folder SubFolder file.txt
# Result: C:\Folder\SubFolder\file.txt

# Combine paths
Combine-Path C:\Folder SubFolder
# Result: C:\Folder\SubFolder

# Get parent
Split-Path C:\Folder\SubFolder\file.txt -Parent
# Result: C:\Folder\SubFolder

# Get leaf
Split-Path C:\Folder\SubFolder\file.txt -Leaf
# Result: file.txt

# Get extension
[System.IO.Path]::GetExtension("file.txt")
# Result: .txt

# Get filename without extension
[System.IO.Path]::GetFileNameWithoutExtension("file.txt")
# Result: file
```

### Resolve Paths

```powershell
# Resolve relative to absolute
Resolve-Path .\file.txt

# Test path exists
Test-Path C:\folder\file.txt

# Get absolute path
Resolve-Path ..\file.txt

# Resolve to provider path
Convert-Path C:\folder
```

### Temporary Files

```powershell
# Create temp file
$tempFile = [System.IO.Path]::GetTempFileName()

# Create temp path
$tempPath = [System.IO.Path]::GetTempPath()

# Unique temp file
$uniqueFile = [System.IO.Path]::GetRandomFileName()
```

---

## Module Summary

### Key Takeaways

1. **Get-Content** reads files, Set-Content/Add-Content writes
2. **Import-Csv/Export-Csv** for tabular data
3. **ConvertTo-Json/ConvertFrom-Json** for JSON data
4. **XML** can be read with [xml] cast or Select-Xml
5. **File attributes** control visibility and behavior
6. **Path cmdlets** make path manipulation easy

### Quick Reference

| Task | Command |
|------|---------|
| Read file | `Get-Content` |
| Write file | `Set-Content` |
| Append | `Add-Content` |
| Read CSV | `Import-Csv` |
| Write CSV | `Export-Csv` |
| Read JSON | `ConvertFrom-Json` |
| Write JSON | `ConvertTo-Json` |
| Check path | `Test-Path` |
| Join paths | `Join-Path` |

---

## Exercises

### Exercise 1: File Operations
```powershell
# 1. Create a new text file with 3 lines
# 2. Read the file
# 3. Add a 4th line
# 4. Read last 2 lines
# 5. Delete the file
```

### Exercise 2: CSV Operations
```powershell
# 1. Create CSV with columns: Name, Age, City
# 2. Add 5 records
# 3. Import and filter by age
# 4. Sort by name
# 5. Export filtered results
```

### Exercise 3: JSON Operations
```powershell
# 1. Create JSON structure with nested objects
# 2. Write to file
# 3. Read back
# 4. Modify a property
# 5. Write updated JSON
```

### Exercise 4: Log Parsing
```powershell
# Parse a log file and:
# 1. Extract error lines
# 2. Count errors by type
# 3. Show timestamps
# 4. Export summary to CSV
```

### Exercise 5: File Attributes
```powershell
# 1. Create a file
# 2. Set as Hidden and ReadOnly
# 3. Verify attributes
# 4. Remove attributes
# 5. Verify again
```

---

## Additional Resources

### Official Documentation
- [about_FileSystem_Provider](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_filesystem_provider)

### Previous Module
[Module 9: Error Handling and Debugging](../09-error-handling/README.md)

### Next Module
[Module 11: The Pipeline](../11-pipeline/README.md)
