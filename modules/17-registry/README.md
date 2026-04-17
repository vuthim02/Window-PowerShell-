# Module 17: Working with the Registry

## Learning Objectives
- Navigate the Registry
- Read and write registry values
- Create registry scripts

## Table of Contents
1. [Registry Basics](#1-registry-basics)
2. [Registry Operations](#2-registry-operations)
3. [Practical Examples](#3-practical-examples)

---

## 1. Registry Basics

### Registry Drives

```powershell
# Navigate like file system
Set-Location HKCU:\Software
Get-ChildItem

# Common paths
HKCU:\Software\Microsoft\Windows
HKLM:\Software\Microsoft\Windows
```

### Registry Hives

| Drive | Hive | Description |
|-------|------|-------------|
| HKCU: | HKEY_CURRENT_USER | Current user settings |
| HKLM: | HKEY_LOCAL_MACHINE | System-wide settings |
| HKCR: | HKEY_CLASSES_ROOT | File associations |
| HKU: | HKEY_USERS | User profiles |
| HKCC: | HKEY_CURRENT_CONFIG | Current config |

---

## 2. Registry Operations

### Reading Values

```powershell
# Get item property
Get-ItemProperty -Path HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion -Name ProgramFilesDir

# Get all values
Get-ItemProperty -Path HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion

# Read with provider
Get-Item HKCU:\Software\Microsoft\Windows | Select-Object -ExpandProperty Property
```

### Writing Values

```powershell
# Set string value
Set-ItemProperty -Path HKCU:\Software\MyApp -Name "Setting" -Value "Value"

# Set DWORD
New-Item -Path HKCU:\Software\MyApp -Force | Out-Null
New-ItemProperty -Path HKCU:\Software\MyApp -Name "Count" -Value 10 -PropertyType DWord

# Remove value
Remove-ItemProperty -Path HKCU:\Software\MyApp -Name "Count"
```

---

## 3. Practical Examples

### List Startup Programs

```powershell
function Get-StartupPrograms {
    @(
        @{Path="HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run"; Name="Current User"}
        @{Path="HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run"; Name="Local Machine"}
    ) | ForEach-Object {
        $props = Get-ItemProperty -Path $_.Path -ErrorAction SilentlyContinue
        if ($props) {
            $props.PSObject.Properties | Where-Object { $_.Name -notlike "PS*" } | 
                Select-Object @{N='Source';E={$_.Name}}, Value
        }
    }
}
```

### Create Registry Backup

```powershell
function Backup-RegistryKey {
    param([string]$Path, [string]$OutputFile)
    
    $key = Get-Item -Path $Path
    $values = $key.GetValueKind() | ForEach-Object {
        [PSCustomObject]@{
            Name = $_.Name
            Value = $_.GetValue($_.Name)
            Type = $_.GetValueKind($_.Name)
        }
    }
    $values | Export-Csv $OutputFile -NoTypeInformation
}
```

---

## Exercises

### Exercise 1: Registry Queries
```powershell
# 1. Find all startup entries
# 2. List installed software
# 3. Read Windows version from registry
```

### Exercise 2: Registry Modification
```powershell
# 1. Create a registry key
# 2. Add string and DWORD values
# 3. Delete the key
```

---

## Previous Module
[Module 16: Services and Processes](../16-services-processes/README.md)

### Next Module
[Module 18: User Management and Security](../18-user-security/README.md)
