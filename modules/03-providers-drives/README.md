# Module 3: Working with Providers and Drives

## Learning Objectives
By the end of this module, you will:
- Understand PowerShell providers and their purpose
- Work with different PowerShell drives
- Navigate the Registry like a file system
- Access environment variables
- Access certificate stores
- Create custom PSDrive

## Table of Contents
1. [Understanding Providers](#1-understanding-providers)
2. [Listing Providers](#2-listing-providers)
3. [Understanding PSDrive](#3-understanding-psdrive)
4. [Working with the File System](#4-working-with-the-file-system)
5. [Working with the Registry](#5-working-with-the-registry)
6. [Working with Environment Variables](#6-working-with-environment-variables)
7. [Working with Certificates](#7-working-with-certificates)
8. [Creating Custom PSDrive](#8-creating-custom-psdrive)
9. [Exercises](#exercises)

---

## 1. Understanding Providers

### What is a Provider?

A **PowerShell Provider** is an adapter that makes a data store available as a PowerShell drive. Providers expose different types of data through a common interface - the file system metaphor.

### Why Providers?

Without providers, you would need different commands for different data stores:

```
Without Providers (Hypothetical):
- Get-File
- Get-RegistryKey
- Get-EnvironmentVariable
- Get-Certificate

With Providers:
- Get-ChildItem (works for ALL data stores)
- Get-Content (works for ALL data stores)
```

### How Providers Work

PowerShell providers expose data as **drives** that you navigate with standard commands:

```powershell
# File system
Set-Location C:\Windows

# Registry
Set-Location HKLM:\SOFTWARE

# Environment variables
Set-Location Env:

# All use the same commands!
```

---

## 2. Listing Providers

### Get-PSProvider

View all available providers:

```powershell
Get-PSProvider
```

**Sample Output:**
```
Name                 Capabilities                        Drives
----                 ------------                        ------
Registry             ShouldProcess                       {HKLM, HKCU}
Alias               ShouldProcess                       {Alias}
Environment         ShouldProcess                       {Env:}
FileSystem          Filter, ShouldProcess               {C, D, A:}
Function            ShouldProcess                       {Function:}
Variable            ShouldProcess                       {Variable:}
WSMan               Credentials                         {WSMan:}
```

### Provider Capabilities

| Capability | Description |
|-----------|-------------|
| Filter | Provider supports -Filter parameter |
| ShouldProcess | Provider supports -WhatIf and -Confirm |
| Credentials | Provider supports alternate credentials |
| Transactions | Provider supports transactions |

### Getting Provider Details

```powershell
Get-PSProvider -PSProvider FileSystem
Get-PSProvider -PSProvider Registry
```

---

## 3. Understanding PSDrive

### What is PSDrive?

A **PSDrive** is a virtual or mapped drive that PowerShell uses to access data stores through providers.

### Listing Available Drives

```powershell
Get-PSDrive
```

**Output:**
```
Name           Used (GB)     Free (GB) Provider      Root
----           ---------     --------- --------      ----
Alias                                  Alias
C                 100.23        50.45 FileSystem    C:\
D                 500.00       200.00 FileSystem    D:\
Env                                   Environment
Function                               Function
HKCU                                  Registry     HKEY_CURRENT_USER
HKLM                                  Registry     HKEY_LOCAL_MACHINE
Variable                              Variable
WSMan                                 WSMan
```

### Drive Types

| Drive | Provider | Purpose |
|-------|----------|---------|
| C:, D:, etc. | FileSystem | Physical drives |
| Alias: | Alias | PowerShell aliases |
| Env: | Environment | Environment variables |
| Function: | Function | PowerShell functions |
| HKCU: | Registry | Current user registry |
| HKLM: | Registry | Local machine registry |
| Variable: | Variable | PowerShell variables |
| WSMan: | WSMan | WS-Management config |

---

## 4. Working with the File System

### Basic File System Operations

We've covered this in Module 2, but let's review:

```powershell
# Navigate
Set-Location C:\Windows\System32

# List contents
Get-ChildItem

# Create folder
New-Item -ItemType Directory -Path C:\TestFolder

# Create file
New-Item -ItemType File -Path C:\TestFolder\test.txt

# Copy
Copy-Item C:\TestFolder\test.txt -Destination C:\Backup\

# Move
Move-Item C:\TestFolder\test.txt -Destination C:\Archive\

# Remove
Remove-Item C:\TestFolder -Recurse -Force
```

### File Attributes

```powershell
# Get file attributes
Get-Item C:\file.txt | Select-Object Attributes, CreationTime, LastWriteTime

# Set file attributes
Set-ItemProperty C:\file.txt -Name Attributes -Value Hidden
Set-ItemProperty C:\file.txt -Name Attributes -Value ReadOnly

# View hidden files
Get-ChildItem -Force
```

### Symbolic Links

```powershell
# Create symbolic link
New-Item -ItemType SymbolicLink -Path C:\Link -Target C:\Target

# Create hard link
New-Item -ItemType HardLink -Path C:\HardLink.txt -Target C:\Original.txt
```

---

## 5. Working with the Registry

### Registry Navigation

The Registry is exposed through the Registry provider:

```powershell
# Navigate to registry
Set-Location HKLM:\SOFTWARE\Microsoft\Windows

# List keys
Get-ChildItem

# Go to current user registry
Set-Location HKCU:\SOFTWARE

# Go to classes root
Set-Location HKCR:\CLSID
```

### Common Registry Paths

| Root Key | PSDrive | Full Path |
|----------|---------|-----------|
| HKEY_LOCAL_MACHINE | HKLM: | HKLM:\SOFTWARE |
| HKEY_CURRENT_USER | HKCU: | HKCU:\SOFTWARE |
| HKEY_CLASSES_ROOT | HKCR: | HKCR:\CLSID |
| HKEY_USERS | HKU: | HKU:\.DEFAULT |
| HKEY_CURRENT_CONFIG | HKCC: | HKCC:\SYSTEM |

### Registry Values

#### Get-ItemProperty
Read registry values:
```powershell
# Read a value
Get-ItemProperty -Path HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion -Name ProgramFilesDir

# Read all values
Get-ItemProperty -Path HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion
```

#### Set-ItemProperty
Set registry values:
```powershell
# Set string value
Set-ItemProperty -Path HKCU:\Software\MyApp -Name "Setting1" -Value "Hello"

# Set DWORD value
Set-ItemProperty -Path HKCU:\Software\MyApp -Name "Count" -Value 10 -Type DWord

# Set multiple values
New-Item -Path HKCU:\Software\MyApp
Set-ItemProperty -Path HKCU:\Software\MyApp -Name "Setting1" -Value "Hello"
Set-ItemProperty -Path HKCU:\Software\MyApp -Name "Count" -Value 10 -Type DWord
```

#### New-ItemProperty
Create new registry values:
```powershell
New-Item -Path HKCU:\Software\TestApp -Force | Out-Null
New-ItemProperty -Path HKCU:\Software\TestApp -Name "Version" -Value "1.0" -PropertyType String
New-ItemProperty -Path HKCU:\Software\TestApp -Name "MaxCount" -Value 100 -PropertyType DWord
```

### Registry Value Types

| Type | Description | .NET Type |
|------|-------------|-----------|
| String | Regular string | REG_SZ |
| ExpandString | String with env vars | REG_EXPAND_SZ |
| Binary | Binary data | REG_BINARY |
| DWORD | 32-bit number | REG_DWORD |
| MultiString | Multiple strings | REG_MULTI_SZ |
| QWord | 64-bit number | REG_QWORD |

### Registry Examples

#### Find Installed Programs
```powershell
Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* |
    Select-Object DisplayName, DisplayVersion, Publisher |
    Where-Object DisplayName
```

#### Find Startup Programs
```powershell
Get-ItemProperty HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run
Get-ItemProperty HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run
```

---

## 6. Working with Environment Variables

### Environment Drive

Access environment variables through the Env: drive:

```powershell
# Navigate to environment variables
Set-Location Env:

# List all
Get-ChildItem

# List specific
Get-ChildItem -Name PATH
Get-ChildItem -Name USERNAME
```

### Reading Environment Variables

```powershell
# Read specific variable
$env:USERNAME
$env:COMPUTERNAME
$env:PATH
$env:windir

# Using Get-ItemProperty
Get-ItemProperty -Path Env:\USERNAME
```

### Setting Environment Variables

#### Current Session Only
```powershell
$env:MyVariable = "Hello"
$env:PATH += ";C:\NewPath"
```

#### Permanent (Current User)
```powershell
[Environment]::SetEnvironmentVariable("MyVariable", "Hello", "User")
```

#### Permanent (Machine - Requires Admin)
```powershell
[Environment]::SetEnvironmentVariable("MyVariable", "Hello", "Machine")
```

### Deleting Environment Variables

```powershell
# Current session
Remove-Item Env:\MyVariable

# Permanent
[Environment]::SetEnvironmentVariable("MyVariable", $null, "User")
```

### PATH Variable

The PATH variable is commonly modified:

```powershell
# View PATH (as array)
$env:PATH -split ';'

# Add to PATH
$env:PATH += ";C:\Program Files\MyApp\bin"

# Remove from PATH
$newPath = ($env:PATH -split ';' | Where-Object { $_ -notlike '*MyApp*' }) -join ';'
$env:PATH = $newPath
```

### Common Environment Variables

| Variable | Description |
|----------|-------------|
| USERNAME | Current user name |
| COMPUTERNAME | Computer name |
| USERPROFILE | User profile folder |
| HOMEDRIVE | Home drive |
| HOMEPATH | Home folder path |
| TEMP/TMP | Temp folder |
| WINDIR | Windows folder |
| SYSTEMROOT | System root |
| PATH | Executable search path |
| PSModulePath | PowerShell module path |

---

## 7. Working with Certificates

### Certificate Drive

Access certificates through the Certificate provider:

```powershell
# Navigate to certificate store
Set-Location Cert:

# List drives/stores
Get-ChildItem
```

### Certificate Locations

| Store | Path | Purpose |
|-------|------|---------|
| CurrentUser\My | Cert:\CurrentUser\My | Personal certificates |
| CurrentUser\Root | Cert:\CurrentUser\Root | Trusted root CAs |
| LocalMachine\My | Cert:\LocalMachine\My | Computer certificates |
| LocalMachine\Root | Cert:\LocalMachine\Root | Trusted root CAs |

### Viewing Certificates

```powershell
# List personal certificates
Get-ChildItem Cert:\CurrentUser\My

# List with details
Get-ChildItem Cert:\CurrentUser\My | Format-List Subject, Issuer, Thumbprint, NotBefore, NotAfter

# Find certificate by thumbprint
Get-ChildItem Cert:\CurrentUser\My -Thumbprint "1234567890ABCDEF"

# Find expired certificates
Get-ChildItem Cert:\CurrentUser\My | Where-Object { $_.NotAfter -lt (Get-Date) }

# Find certificates by subject
Get-ChildItem Cert:\CurrentUser\My | Where-Object { $_.Subject -like "*contoso.com*" }
```

### Certificate Properties

```powershell
$cert = Get-ChildItem Cert:\CurrentUser\My | Select-Object -First 1

# Basic properties
$cert.Subject
$cert.Issuer
$cert.Thumbprint
$cert.NotBefore
$cert.NotAfter

# Extensions
$cert.Extensions | Select-Object *
```

---

## 8. Creating Custom PSDrive

### New-PSDrive

Create custom drives:

```powershell
# Basic PSDrive
New-PSDrive -Name WorkDocs -PSProvider FileSystem -Root C:\Work\Documents

# Persist across sessions
New-PSDrive -Name WorkDocs -PSProvider FileSystem -Root C:\Work\Documents -Persist

# Using credentials
New-PSDrive -Name Remote -PSProvider FileSystem -Root \\Server\Share -Credential (Get-Credential)
```

### Remove-PSDrive

```powershell
Remove-PSDrive -Name WorkDocs
```

### Using PSDrive for Quick Access

```powershell
# Create a drive for frequently accessed location
New-PSDrive -Name Projects -PSProvider FileSystem -Root C:\Dev\Projects -Persist

# Now you can access quickly
Set-Location Projects:
Get-ChildItem
```

### Example: Database PSDrive

While PowerShell doesn't have a native database provider, you can create functions:

```powershell
# Not a true PSDrive, but similar functionality
function Get-DataLocation {
    Set-Location \\DatabaseServer\SharedData
}

# Or use a mapped function
function Set-DataLocation {
    param([string]$Path)
    Set-Location "C:\Data\$Path"
}
```

---

## Module Summary

### Key Takeaways

1. **Providers** expose different data stores through a common interface
2. **PSDrives** are virtual drives for accessing provider data
3. **Registry** can be navigated like a file system
4. **Environment variables** are accessed through Env: drive
5. **Certificates** are managed through Cert: drive
6. **Custom PSDrives** can simplify access to frequently used locations

### Commands Learned

| Command | Description |
|---------|-------------|
| `Get-PSProvider` | List available providers |
| `Get-PSDrive` | List available drives |
| `Get-ItemProperty` | Read registry/file properties |
| `Set-ItemProperty` | Set registry/file properties |
| `New-ItemProperty` | Create registry values |
| `New-PSDrive` | Create custom drive |
| `Remove-PSDrive` | Remove custom drive |

---

## Exercises

### Exercise 1: Explore Providers
1. List all available providers
2. Check what drives each provider has
3. Note the capabilities of each provider

### Exercise 2: Registry Navigation
1. Navigate to HKCU:\Software
2. List all subkeys
3. Create a test key with a few values
4. Read the values back
5. Delete the test key

### Exercise 3: Environment Variables
1. List all environment variables
2. Find the value of PATH
3. Add a custom variable
4. Read it back
5. Delete your custom variable

### Exercise 4: Working with Certificates
1. List your personal certificates
2. Find certificates expiring within 30 days
3. View certificate details for one certificate

### Exercise 5: Custom PSDrive
1. Create a PSDrive for your Documents folder
2. Use it to navigate
3. Remove it when done

### Exercise 6: Registry Analysis
Write a script that:
1. Lists all startup programs from registry
2. Lists installed programs
3. Exports results to a text file

### Exercise 7: PATH Management
Create a script that:
1. Adds a new folder to PATH
2. Verifies it's added
3. Removes the folder from PATH

---

## Additional Resources

### Official Documentation
- [about_Providers](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_providers)
- [Registry Provider](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_registry_provider)

### Previous Module
[Module 2: Basic Commands and Cmdlets](../02-basic-commands/README.md)

### Next Module
[Module 4: Variables and Data Types](../04-variables-data-types/README.md)
