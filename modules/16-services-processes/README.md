# Module 16: Working with Services and Processes

## Learning Objectives
- Manage Windows services
- Monitor processes
- Create service monitoring scripts

## Table of Contents
1. [Service Management](#1-service-management)
2. [Process Management](#2-process-management)
3. [Monitoring Scripts](#3-monitoring-scripts)

---

## 1. Service Management

### Service Cmdlets

```powershell
# Get all services
Get-Service

# Get specific service
Get-Service -Name Spooler

# Start service
Start-Service -Name Spooler

# Stop service
Stop-Service -Name Spooler

# Restart service
Restart-Service -Name Spooler

# Set start type
Set-Service -Name Spooler -StartupType Automatic
```

### Service Filtering

```powershell
# Running services
Get-Service | Where-Object Status -eq 'Running'

# Automatic services
Get-Service | Where-Object StartType -eq 'Automatic'

# By name pattern
Get-Service -Name 'Win*'
```

---

## 2. Process Management

### Process Cmdlets

```powershell
# Get all processes
Get-Process

# Get by name
Get-Process -Name notepad

# Start process
Start-Process notepad

# Stop process
Stop-Process -Name notepad
Stop-Process -Id 1234

# Wait for process
Start-Process notepad
Wait-Process -Name notepad
```

### Process Monitoring

```powershell
# Top CPU consumers
Get-Process | Sort-Object CPU -Descending | Select-Object -First 10

# Top memory users
Get-Process | Sort-Object WorkingSet -Descending | Select-Object -First 10

# Watch process
Get-Process | Where-Object Name -eq 'chrome' | 
    Select-Object Name, @{N='MemoryMB';E={[math]::Round($_.WorkingSet/1MB,2)}}
```

---

## 3. Monitoring Scripts

### Service Monitor

```powershell
function Watch-Service {
    param([string]$ServiceName)
    
    while ($true) {
        $svc = Get-Service -Name $ServiceName
        Write-Host "$(Get-Date) - $($svc.Status)"
        Start-Sleep -Seconds 5
    }
}
```

### Process Watcher

```powershell
function Watch-Process {
    param([string]$ProcessName)
    
    $running = $true
    while ($running) {
        $proc = Get-Process -Name $ProcessName -ErrorAction SilentlyContinue
        if ($proc) {
            Write-Host "$(Get-Date) - PID: $($proc.Id) - Memory: $([math]::Round($proc.WorkingSet/1MB,2)) MB"
        }
        Start-Sleep -Seconds 5
    }
}
```

---

## Exercises

### Exercise 1: Service Operations
```powershell
# 1. List all stopped services
# 2. Find automatic startup services
# 3. Create service restart function
```

### Exercise 2: Process Operations
```powershell
# 1. Find process using most memory
# 2. Monitor a process for 1 minute
# 3. Create process report script
```

---

## Previous Module
[Module 15: CIM and WMI](../15-cim-wmi/README.md)

### Next Module
[Module 17: Working with the Registry](../17-registry/README.md)
