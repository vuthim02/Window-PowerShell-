# Module 15: CIM and WMI

## Learning Objectives
- Understand CIM vs WMI
- Use Get-CimInstance
- Query WMI classes
- Work with CIM sessions
- Build management scripts

## Table of Contents
1. [CIM vs WMI](#1-cim-vs-wmi)
2. [Get-CimInstance](#2-get-ciminstance)
3. [CIM Classes](#3-cim-classes)
4. [Remote CIM](#4-remote-cim)
5. [Practical Examples](#5-practical-examples)

---

## 1. CIM vs WMI

### What is CIM?

Common Information Model (CIM) is Microsoft's modern management interface for Windows systems.

### Comparison

| Feature | WMI | CIM |
|---------|-----|-----|
| Protocol | DCOM | WS-Man |
| Portability | Windows only | Cross-platform |
| Performance | Moderate | Better |
| Firewall | Problematic | Firewall-friendly |
| Sessions | No | Yes |

### Why Use CIM?

1. Cross-platform compatibility
2. Better performance
3. Firewall friendly
4. Session reuse

---

## 2. Get-CimInstance

### Basic Usage

```powershell
# Get OS information
Get-CimInstance Win32_OperatingSystem

# Get computer info
Get-CimInstance Win32_ComputerSystem

# Get processes
Get-CimInstance Win32_Process

# Get services
Get-CimInstance Win32_Service
```

### Filtering

```powershell
# Filter at source (efficient)
Get-CimInstance Win32_Process -Filter "Name='notepad.exe'"

# Filter after retrieval (less efficient)
Get-CimInstance Win32_Process | Where-Object Name -eq 'notepad.exe'

# Multiple filters
Get-CimInstance Win32_Service -Filter "State='Running' AND StartType='Automatic'"
```

### Property Selection

```powershell
# Select specific properties
Get-CimInstance Win32_OperatingSystem | 
    Select-Object Caption, Version, BuildNumber

# All properties
Get-CimInstance Win32_OperatingSystem -Property *
```

---

## 3. CIM Classes

### Common Classes

| Class | Description |
|-------|-------------|
| Win32_OperatingSystem | OS information |
| Win32_ComputerSystem | Hardware summary |
| Win32_Processor | CPU information |
| Win32_LogicalDisk | Disk drives |
| Win32_NetworkAdapter | Network adapters |
| Win32_Process | Running processes |
| Win32_Service | Windows services |
| Win32_Product | Installed programs |
| Win32_EventLog | Event log config |

### Listing Classes

```powershell
# List all classes
Get-CimClass

# Search for classes
Get-CimClass | Where-Object CimClassName -like "*Process*"

# Classes in specific namespace
Get-CimClass -Namespace root/cimv2
```

### Exploring Classes

```powershell
# Get class definition
Get-CimClass Win32_OperatingSystem

# Get class properties
(Get-CimClass Win32_OperatingSystem).CimClassProperties

# Get class methods
(Get-CimClass Win32_OperatingSystem).CimClassMethods
```

---

## 4. Remote CIM

### Remote Queries

```powershell
# Query remote computer
Get-CimInstance Win32_OperatingSystem -ComputerName Server01

# With credentials
Get-CimInstance Win32_OperatingSystem -ComputerName Server01 -Credential $cred

# Multiple computers
Get-CimInstance Win32_OperatingSystem -ComputerName Server01, Server02
```

### CIM Sessions

```powershell
# Create session
$session = New-CimSession -ComputerName Server01

# Use session
Get-CimInstance -CimSession $session Win32_OperatingSystem

# Multiple sessions
$sessions = New-CimSession -ComputerName Server01, Server02, Server03
Get-CimInstance -CimSession $sessions Win32_OperatingSystem

# Clean up
Remove-CimSession $session
```

### Session Options

```powershell
# Configure session options
$options = New-CimSessionOption -Protocol Dcom

# Create session with options
$session = New-CimSession -ComputerName Server01 -SessionOption $options
```

---

## 5. Practical Examples

### System Information Script

```powershell
function Get-SystemInfo {
    param([string]$ComputerName = $env:COMPUTERNAME)
    
    $os = Get-CimInstance Win32_OperatingSystem -ComputerName $ComputerName
    $cs = Get-CimInstance Win32_ComputerSystem -ComputerName $ComputerName
    
    [PSCustomObject]@{
        ComputerName = $cs.Name
        OS = $os.Caption
        Version = $os.Version
        TotalRAM = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)
        Manufacturer = $cs.Manufacturer
        Model = $cs.Model
    }
}
```

### Disk Space Report

```powershell
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{N='SizeGB';E={[math]::Round($_.Size / 1GB, 2)}},
        @{N='FreeGB';E={[math]::Round($_.FreeSpace / 1GB, 2)}},
        @{N='PercentFree';E={[math]::Round($_.FreeSpace / $_.Size * 100, 2)}}
```

### Service Manager

```powershell
function Get-RemoteService {
    param(
        [string]$ComputerName,
        [string]$ServiceName
    )
    
    Get-CimInstance Win32_Service -ComputerName $ComputerName |
        Where-Object Name -like "*$ServiceName*"
}
```

---

## Exercises

### Exercise 1: Basic Queries
```powershell
# Get:
# 1. Operating system details
# 2. Disk space info
# 3. Network adapters
# 4. Running services
```

### Exercise 2: Remote Queries
```powershell
# Query remote computer for:
# 1. System info
# 2. Processes
# 3. Services
```

### Exercise 3: Report Script
```powershell
# Create script that:
# 1. Gets disk space for multiple servers
# 2. Formats as table
# 3. Exports to CSV
```

---

## Additional Resources

### Official Documentation
- [CimCmdlets Module](https://learn.microsoft.com/en-us/powershell/module/cimcmdlets/)

### Previous Module
[Module 14: Remote Management](../14-remoting/README.md)

### Next Module
[Module 16: Services and Processes](../16-services-processes/README.md)
