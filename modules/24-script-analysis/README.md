# Module 24: Script Analysis and Best Practices

## Learning Objectives
By the end of this module, you will:
- Use PSScriptAnalyzer for code quality
- Follow PowerShell best practices
- Write maintainable scripts
- Implement security best practices
- Create coding standards

## Table of Contents
1. [PSScriptAnalyzer](#1-psscriptanalyzer)
2. [Code Quality Rules](#2-code-quality-rules)
3. [Naming Conventions](#3-naming-conventions)
4. [Script Security](#4-script-security)
5. [Best Practices](#5-best-practices)
6. [Coding Standards](#6-coding-standards)
7. [Exercises](#exercises)

---

## 1. PSScriptAnalyzer

### What is PSScriptAnalyzer?

Static code analysis tool for PowerShell scripts.

### Installation

```powershell
# Install from PowerShell Gallery
Install-Module -Name PSScriptAnalyzer -Force

# Check version
Get-Module PSScriptAnalyzer -ListAvailable
```

### Basic Usage

```powershell
# Analyze script
Invoke-ScriptAnalyzer -Path C:\Scripts\MyScript.ps1

# Analyze directory
Invoke-ScriptAnalyzer -Path C:\Scripts

# Analyze script block
Invoke-ScriptAnalyzer -ScriptBlock { Get-Process }

# Analyze AST directly
Invoke-ScriptAnalyzer -Path C:\Scripts\MyScript.ps1 -Recurse
```

### Output Options

```powershell
# Get all findings
$issues = Invoke-ScriptAnalyzer -Path .\MyScript.ps1

# Filter by severity
$issues | Where-Object Severity -eq 'Error'
$issues | Where-Object Severity -eq 'Warning'

# Get rule names
$issues | Select-Object -ExpandProperty RuleName -Unique

# Get findings count
Invoke-ScriptAnalyzer -Path .\MyScript.ps1 | Group-Object Severity
```

### Available Rules

```powershell
# List all rules
Get-ScriptAnalyzerRule

# List by category
Get-ScriptAnalyzerRule | Group-Object Severity

# List rules in category
Get-ScriptAnalyzerRule | Where-Object { $_.RuleName -like "*Use*"

# Get specific rule
Get-ScriptAnalyzerRule -Name PSUseApprovedVerbs
```

---

## 2. Code Quality Rules

### Error Severity

| Rule | Description |
|------|-------------|
| UseCorrectPrefix | Variable should use approved prefix |
| UseDeclaredVars | Use declared variables |
| AvoidNullOrEmptyHelpMessageAttribute | Null/empty help message |
| AvoidUsingEmptyCatchBlock | Empty catch blocks |
| PSAvoidTrailingWhitespace | Trailing whitespace |

### Warning Severity

| Rule | Description |
|------|-------------|
| UseApprovedVerbs | Use approved PowerShell verbs |
| AvoidGlobalAliases | Avoid global aliases |
| AvoidGlobalFunctions | Avoid global functions |
| AvoidGlobalVars | Avoid global variables |
| AvoidUsingCmdletAliases | Use full cmdlet names |
| AvoidUsingDeprecatedManifestFields | Outdated manifest fields |
| AvoidUsingWriteHost | Use Write-Output instead |
| AvoidDefaultValueSwitchParameter | Switch with default true |
| AvoidUsingPlainTextForPassword | Plain text passwords |
| PSUseBOMForUnicodeEncodedFile | UTF-8 with BOM |
| PSUseOutputToWriteOutput | Use output streams |
| UseCmdletCorrectly | Use cmdlets correctly |
| UseConsistentIndentation | Consistent indentation |
| UseConsistentWhitespace | Use consistent whitespace |
| UseCorrectCasing | Use correct casing |
| UseLiteralInputForPath | Use literal paths |

### Information Severity

| Rule | Description |
|------|-------------|
| MissingModuleManifestFields | Missing manifest fields |
| PlaceCloseBrace | Close brace placement |
| ProvideCommentHelp | Add comment-based help |

---

## 3. Naming Conventions

### Variable Naming

```powershell
# Good - PascalCase, descriptive
$ComputerName = "Server01"
$UserProfile = $env:USERPROFILE
$ProcessCount = 42

# Bad - cryptic names
$x = 42
$foo = "bar"
$a = "value"

# Arrays - plural nouns
$computerNames = @("Server01", "Server02")
$processes = Get-Process
$results = @()

# Hashtables - noun for singular, plural for array
$config = @{}
$serverConfigs = @()
```

### Function Naming

```powershell
# Verb-Noun pattern (required)
function Get-ProcessInfo { }
function Set-ConfigValue { }
function Test-ServiceConnection { }

# Approved verbs
Get-Verb | Where-Object { $_.Approved -eq $true }

# Common approved verbs
Get, Set, New, Remove, Start, Stop, Restart
Enable, Disable, Reset, Sync, Approve
Test, Find, Search, Connect, Disconnect
Export, Import, Backup, Restore
```

### Cmdlet Naming

```powershell
# Full cmdlet names (recommended)
Get-Process | Where-Object { $_.CPU -gt 100 }
Get-Service | Select-Object -First 5

# Avoid aliases in scripts
# Bad: gci, dir, ls, gps, spps
# Good: Get-ChildItem, Get-Process, Stop-Process
```

---

## 4. Script Security

### Security Rules

```powershell
# Check for security issues
Invoke-ScriptAnalyzer -Path .\Script.ps1 -Severity Error

# Common security issues
Invoke-ScriptAnalyzer -Path .\Script.ps1 |
    Where-Object { $_.RuleName -like "*Security*" }
```

### Security Best Practices

```powershell
# Use PSCredential for credentials
function Connect-Server {
    param(
        [Parameter(Mandatory)]
        [PSCredential]$Credential
    )
    
    # Use credential
}

# Avoid hardcoded passwords
# Bad
$password = "PlainTextPassword"

# Good
$password = Read-Host -AsSecureString
$secure = ConvertTo-SecureString $password -AsPlainText -Force

# Use environment variables appropriately
$env:API_KEY = "your-key"  # OK for API keys
# Don't store passwords in env vars permanently

# Validate input
function Process-Data {
    param(
        [Parameter(Mandatory)]
        [ValidateScript({ Test-Path $_ })]
        [string]$Path
    )
}
```

### Secure Script Template

```powershell
#Requires -Version 5.1

<#
.SYNOPSIS
    Script description.

.DESCRIPTION
    Detailed description.

.PARAMETER Name
    Parameter description.

.EXAMPLE
    .\Script.ps1 -Name "Value"

.NOTES
    Author: Your Name
    Requires: Admin rights
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$Name,
    
    [Parameter()]
    [int]$Count = 1
)

# Use strict mode
Set-StrictMode -Version Latest

# Error handling
$ErrorActionPreference = 'Stop'

# Script code here
```

---

## 5. Best Practices

### Script Structure

```powershell
# 1. Requires statement
#Requires -Version 5.1

# 2. Comment-based help
<#
.SYNOPSIS
    Brief description.
#>

# 3. Parameters
param(
    [string]$Input
)

# 4. Constants
Set-Variable -Name CONST_VALUE -Option Constant -Value 100

# 5. Functions
function Get-Data {
    param([string]$Item)
    # Implementation
}

# 6. Main script
Get-Data -Item $Input
```

### Error Handling

```powershell
# Use try/catch for external operations
try {
    $result = Invoke-RestMethod -Uri "https://api.example.com"
}
catch {
    Write-Error "Failed to call API: $($_.Exception.Message)"
    throw
}

# Set error action preference
$ErrorActionPreference = 'Stop'

# Use common parameters
Get-Item C:\file.txt -ErrorAction Stop
```

### Input Validation

```powershell
# Parameter validation
function Set-Config {
    param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,
        
        [ValidateRange(0, 100)]
        [int]$Value,
        
        [ValidateSet('Dev', 'Test', 'Prod')]
        [string]$Environment
    )
}

# Runtime validation
if ($null -eq $input) {
    throw "Input cannot be null"
}
```

### Output Patterns

```powershell
# Return objects for pipeline
function Get-Data {
    param([string]$Filter)
    
    $data | Where-Object { $_ -match $Filter } |
        Select-Object Name, Value
}

# Use Write-Verbose for details
Write-Verbose "Processing item: $item"

# Use Write-Progress for long operations
for ($i = 0; $i -lt 100; $i++) {
    Write-Progress -Activity "Processing" -PercentComplete $i
    # Work
}
```

### Performance Tips

```powershell
# Avoid pipeline in loops
# Bad
foreach ($item in $items) {
    $items | Where-Object { $_ -eq $item }
}

# Good
$filtered = $items | Where-Object { condition }
foreach ($item in $filtered) {
    # Process
}

# Use hashtables for lookups
$lookup = @{}
foreach ($item in $data) {
    $lookup[$item.Id] = $item
}

# Filter early
Get-Process | Where-Object { $_.CPU -gt 10 } | Select-Object Name
```

---

## 6. Coding Standards

### Style Guide

| Rule | Standard |
|------|----------|
| Indentation | 4 spaces |
| Line length | < 120 characters |
| Curly braces | Same line |
| Semicolons | Avoid |
| Comments | Explain why, not what |

### Code Organization

```powershell
# Regions
#region Parameters
param()
#endregion

#region Functions
function Function1 { }
function Function2 { }
#endregion

#region Main
# Code here
#endregion
```

### Comment Style

```powershell
# Single line comment for short notes

<#
Multi-line comment for:
- Detailed explanations
- Documentation
#>

# Header comment block
# ============================================================================
# Script: MyScript.ps1
# Purpose: Does something useful
# Author: Your Name
# Date: 2024-01-01
# ============================================================================
```

### Profile for Standards

```powershell
# VS Code settings.json for PowerShell
{
    "powershell.codeFormatting.preset": "OTBS",
    "powershell.scriptAnalysis.enable": true,
    "powershell.scriptAnalysis.settingsScope": "workspace",
    "files.eol": "\r\n",
    "files.insertFinalNewline": true,
    "files.trimTrailingWhitespace": true
}
```

---

## Module Summary

### Key Takeaways

1. **PSScriptAnalyzer** finds issues automatically
2. **Naming conventions** improve readability
3. **Security** should be prioritized
4. **Best practices** ensure maintainability
5. **Coding standards** keep teams consistent

### Key Rules Summary

| Category | Rule |
|----------|------|
| Errors | UseCorrectPrefix |
| Warnings | UseApprovedVerbs, AvoidGlobalVars |
| Security | AvoidPlainTextPasswords |
| Style | UseConsistentIndentation |

---

## Exercises

### Exercise 1: Analyze Script
```powershell
# 1. Run PSScriptAnalyzer on your scripts
# 2. Fix all errors
# 3. Fix all warnings
```

### Exercise 2: Create Standards Checklist
```powershell
# Create a checklist of:
# 1. Required script header
# 2. Parameter validation
# 3. Error handling
# 4. Output format
```

### Exercise 3: Refactor Script
```powershell
# 1. Take a messy script
# 2. Apply all best practices
# 3. Re-run PSScriptAnalyzer
```

---

## Additional Resources

### Official Documentation
- [PSScriptAnalyzer Rules](https://learn.microsoft.com/en-us/powershell/utility-modules/psscriptanalyzer/rules-recommendations)
- [PowerShell Best Practices](https://github.com/HotCakeX/Harden-Windows-Security/wiki/PowerShell-Best-Practices-To-Follow-When-Coding)

### Previous Module
[Module 23: Testing with Pester](../23-pester-testing/README.md)

### Next Module
[Module 25: Advanced Scripting Patterns](../25-advanced-patterns/README.md)
