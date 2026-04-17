# Module 9: Error Handling and Debugging

## Learning Objectives
By the end of this module, you will:
- Understand error types in PowerShell
- Use try/catch/finally blocks
- Handle terminating and non-terminating errors
- Use common parameters for error handling
- Debug PowerShell scripts
- Write to log files

## Table of Contents
1. [Error Types](#1-error-types)
2. [Error Variables](#2-error-variables)
3. [Try/Catch/Finally](#3-trycatchfinally)
4. [ErrorAction Preference](#4-erroraction-preference)
5. [Throwing Errors](#5-throwing-errors)
6. [Debugging](#6-debugging)
7. [Logging](#7-logging)
8. [Exercises](#exercises)

---

## 1. Error Types

### Non-Terminating Errors

Errors that don't stop script execution:

```powershell
# Example: Service doesn't exist
Get-Service -Name "NonExistentService"

# Error displayed but script continues
Write-Host "This still runs"
```

### Terminating Errors

Errors that stop script execution:

```powershell
# Example: Division by zero
$x = 10 / 0  # This stops the script

Write-Host "This won't run"
```

### Cmdlet Errors

Most cmdlets generate **non-terminating errors**:

```powershell
# These don't stop execution
Get-Process -Name "Notepad"
Get-Service -Name "FakeService"
Get-Item "C:\DoesNotExist"
```

### When Errors Become Terminating

| Condition | Error Type |
|-----------|-----------|
| Cmdlet with `-ErrorAction Stop` | Terminating |
| Throw statement | Terminating |
| Invalid syntax | Parse error |
| Type conversion failure | Terminating |

---

## 2. Error Variables

### $Error Variable

Stores all errors in the session:

```powershell
# Get most recent error
$Error[0]

# Get last error message
$Error[0].Exception.Message

# Number of errors
$Error.Count

# First error from this session
$Error[0] | Select-Object *

# View last 10 errors
$Error | Select-Object -First 10
```

### Error Object Properties

```powershell
$Error[0] | Get-Member -MemberType Properties | Select-Object Name
```

| Property | Description |
|----------|-------------|
| Exception | The exception object |
| TargetObject | Object that caused error |
| CategoryInfo | Error category |
| ErrorDetails | Additional details |
| InvocationInfo | Where error occurred |
| ScriptStackTrace | Call stack |

### $? Variable

True if last command succeeded:

```powershell
Get-Service -Name "Spooler"
$?  # $true (if service exists)

Get-Service -Name "NonExistent"
$?  # $false
```

### $LASTEXITCODE

Exit code from external programs:

```powershell
# Run an external command
ping localhost
$LASTEXITCODE  # 0 for success
```

---

## 3. Try/Catch/Finally

### Basic Try/Catch

```powershell
try {
    # Code that might fail
    Get-Item "C:\SomeFile.txt"
}
catch {
    # Handle the error
    Write-Host "An error occurred: $($_.Exception.Message)"
}
```

### Catch Specific Exceptions

```powershell
try {
    $result = 10 / 0
}
catch [System.DivideByZeroException] {
    Write-Host "Cannot divide by zero!"
}
catch [System.Management.Automation.ItemNotFoundException] {
    Write-Host "File not found!"
}
catch {
    Write-Host "Other error: $($_.Exception.Message)"
}
```

### Catch with Exception Details

```powershell
try {
    Get-Item "C:\nonexistent.txt"
}
catch {
    Write-Host "Exception Type: $($_.Exception.GetType().FullName)"
    Write-Host "Message: $($_.Exception.Message)"
    Write-Host "Stack Trace: $($_.ScriptStackTrace)"
}
```

### Try/Catch/Finally

The `finally` block always runs:

```powershell
$connection = $null

try {
    Write-Host "Connecting..."
    $connection = "Connected"
    # Simulate operation
    throw "Something went wrong"
}
catch {
    Write-Host "Error: $($_.Exception.Message)"
}
finally {
    Write-Host "Cleaning up..."
    $connection = $null
}
Write-Host "Done"
```

### Try/Catch Without Catch

```powershell
# Finally still runs
try {
    $result = 10 / 2
}
finally {
    Write-Host "Cleanup always runs"
}
```

### Common Parameters vs Try/Catch

| Method | Use When |
|--------|----------|
| `-ErrorAction` | Cmdlet-specific handling |
| Try/Catch | Complex error logic |
| Both | Combined approach |

```powershell
try {
    Get-Item "C:\file.txt" -ErrorAction Stop
    Write-Host "File exists!"
}
catch {
    Write-Host "Error: $($_.Exception.Message)"
}
```

---

## 4. ErrorAction Preference

### ErrorAction Values

| Value | Behavior |
|-------|----------|
| Continue | Show error, continue (default) |
| SilentlyContinue | Hide error, continue |
| Stop | Treat as terminating |
| Inquire | Ask user what to do |
| Ignore | Hide error, don't add to $Error |

### Setting ErrorAction

```powershell
# Per cmdlet
Get-Item "C:\nonexistent" -ErrorAction SilentlyContinue

# Script level
$ErrorActionPreference = "SilentlyContinue"

# In function
function Test-Function {
    [CmdletBinding()]
    param()
    
    $ErrorActionPreference = "Stop"
    # Function code
}
```

### Common Parameter -ErrorAction

```powershell
# Stop on error
Get-Process -Name "Fake" -ErrorAction Stop

# Silently continue
Get-Process -Name "Fake" -ErrorAction SilentlyContinue

# Query preference
Get-Process -Name "Fake" -ErrorAction Inquire
```

### -ErrorVariable

Store errors in a variable:

```powershell
Get-Service -Name "FakeService" -ErrorAction Continue -ErrorVariable myErrors

# myErrors now contains any errors
$myErrors

# Prefix with + to append
Get-Process -Name "Fake" -ErrorAction Continue -ErrorVariable +myErrors
```

---

## 5. Throwing Errors

### Throw Statement

```powershell
function Divide-Numbers {
    param(
        [int]$Numerator,
        [int]$Denominator
    )
    
    if ($Denominator -eq 0) {
        throw "Cannot divide by zero!"
    }
    
    return $Numerator / $Denominator
}

Divide-Numbers 10 0  # Throws error
```

### Throw Terminating Error

```powershell
function Validate-Age {
    param([int]$Age)
    
    if ($Age -lt 0 -or $Age -gt 150) {
        throw [System.ArgumentOutOfRangeException]::new(
            "Age must be between 0 and 150",
            "Age"
        )
    }
}
```

### Write-Error

Non-terminating error:

```powershell
function Test-Input {
    param($Value)
    
    if ($null -eq $Value) {
        Write-Error "Value cannot be null"
        return
    }
    Write-Host "Valid: $Value"
}
```

### Write-Warning

Warning message:

```powershell
function Set-Config {
    param($Value)
    
    if ($Value -lt 0) {
        Write-Warning "Negative value converted to 0"
        $Value = 0
    }
    return $Value
}
```

### Write-Verbose and Write-Debug

```powershell
function Get-Data {
    [CmdletBinding()]
    param()
    
    Write-Verbose "Starting data retrieval"
    Write-Debug "Variable X = $x"
    
    # Your code
}
```

---

## 6. Debugging

### Write-Debug

```powershell
function Process-Data {
    [CmdletBinding()]
    param([int]$Number)
    
    Write-Debug "Input number: $Number"
    
    if ($Number -lt 0) {
        Write-Debug "Number is negative, using absolute value"
        $Number = [Math]::Abs($Number)
    }
    
    Write-Debug "Final value: $Number"
    return $Number * 2
}

Process-Data -Number -5 -Debug
```

### Set-PSDebug

```powershell
# Step mode - execute one line at a time
Set-PSDebug -Step

# Trace mode - show each line
Set-PSDebug -Trace 1

# Turn off
Set-PSDebug -Off
```

### Breakpoints

```powershell
# Set breakpoint on line
Set-PSBreakpoint -Script "C:\script.ps1" -Line 10

# Set breakpoint on variable
Set-PSBreakpoint -Script "C:\script.ps1" -Variable myVar

# Set breakpoint on command
Set-PSBreakpoint -Script "C:\script.ps1" -Command "Get-Process"

# List breakpoints
Get-PSBreakpoint

# Remove breakpoints
Remove-PSBreakpoint -Id 0
```

### Debug Mode in VS Code

1. Set breakpoints by clicking in gutter
2. Press F5 to start debugging
3. Use Debug Console for variable inspection
4. Step Over (F10), Step Into (F11)

### Debug Cmdlets

```powershell
# Enter debug mode
Debug-Process

# Run in debug mode
Debug-Runspace -Name "PowerShell"

# Wait for debugger
Wait-Debugger
```

### Using $DebugPreference

```powershell
# Default is SilentlyContinue
$DebugPreference = "Continue"  # Show debug messages
$DebugPreference = "Stop"       # Stop on debug message
```

---

## 7. Logging

### Write to Log File

```powershell
function Write-Log {
    param(
        [string]$Message,
        [string]$Path = "C:\Logs\log.txt"
    )
    
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$timestamp - $Message" | Out-File -FilePath $Path -Append
}

Write-Log "Script started"
Write-Log "Processing file"
Write-Log "Script completed"
```

### Structured Logging

```powershell
function Write-Log {
    param(
        [Parameter(Mandatory)]
        [string]$Message,
        
        [ValidateSet("INFO", "WARNING", "ERROR", "DEBUG")]
        [string]$Level = "INFO",
        
        [string]$Path = "C:\Logs\log.txt"
    )
    
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logEntry = "[$timestamp] [$Level] $Message"
    
    switch ($Level) {
        "ERROR" { Write-Error $Message }
        "WARNING" { Write-Warning $Message }
        "DEBUG" { Write-Debug $Message }
        default { }
    }
    
    $logEntry | Out-File -FilePath $Path -Append
}
```

### Using Transcript

```powershell
# Start transcript
Start-Transcript -Path "C:\Logs\session.txt"

# Your commands here
Get-Process
Get-Service

# Stop transcript
Stop-Transcript
```

### Advanced Logging Module

```powershell
# Create log entry with source
function Write-EventLog {
    param(
        [string]$Message,
        [string]$Source = "MyApp",
        [string]$LogName = "Application"
    )
    
    # Ensure source exists
    if (-not [System.Diagnostics.EventLog]::SourceExists($Source)) {
        New-EventLog -LogName $LogName -Source $Source -ErrorAction SilentlyContinue
    }
    
    Write-EventLog -LogName $LogName -Source $Source -EventId 1000 -Message $Message -EntryType Information
}
```

---

## Module Summary

### Key Takeaways

1. **Non-terminating errors** don't stop execution
2. **Terminating errors** stop script execution
3. **Try/Catch/Finally** handles errors gracefully
4. **ErrorAction** controls error behavior
5. **$Error** contains all session errors
6. **Write-Debug** helps during development
7. **Logging** is essential for production scripts

### Error Handling Best Practices

```powershell
# Always use try/catch for external operations
try {
    $result = Invoke-RestMethod -Uri "https://api.example.com"
}
catch {
    Write-Error "Failed to call API: $($_.Exception.Message)"
    return $null
}

# Use ErrorAction Stop for critical operations
$file = Get-Item "C:\required.txt" -ErrorAction Stop

# Log errors with context
catch {
    Write-Log "Error in function X: $($_.Exception.Message)" -Level ERROR
    throw
}
```

---

## Exercises

### Exercise 1: Basic Error Handling
```powershell
# Create a function that:
# 1. Takes a file path
# 2. Tries to read the file
# 3. Catches and reports errors gracefully
# 4. Returns $null on error
```

### Exercise 2: Multiple Catch Blocks
```powershell
# Handle different error types:
# 1. FileNotFoundException
# 2. UnauthorizedAccessException
# 3. General exception
```

### Exercise 3: Custom Errors
```powershell
# Create a function that:
# 1. Validates input
# 2. Throws custom error for invalid input
# 3. Catches and handles the error
```

### Exercise 4: Debug Script
```powershell
# Add Write-Debug statements to a function
# Test with -Debug flag
```

### Exercise 5: Logging Script
```powershell
# Create a logging function that:
# 1. Writes to file with timestamp
# 2. Supports different log levels
# 3. Creates log directory if missing
```

### Exercise 6: Robust File Operation
```powershell
# Create a function that:
# 1. Checks if file exists
# 2. Handles locked files
# 3. Handles permission errors
# 4. Uses try/catch/finally
```

### Exercise 7: Error Variables
```powershell
# Experiment with:
# 1. $Error
# 2. $?
# 3. $LASTEXITCODE
# 4. -ErrorVariable parameter
```

---

## Additional Resources

### Official Documentation
- [about_Try_Catch_Finally](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_try_catch_finally)
- [about_CommonParameters](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_commonparameters)

### Previous Module
[Module 8: Functions and Scripts](../08-functions-scripts/README.md)

### Next Module
[Module 10: Working with Files and Folders](../10-files-folders/README.md)
