# Module 14: Remote Management and Remoting

## Learning Objectives
- Understand PowerShell Remoting
- Enable and configure remoting
- Use PSSession
- Execute commands remotely
- Handle credentials

## Table of Contents
1. [Introduction to Remoting](#1-introduction-to-remoting)
2. [Enabling Remoting](#2-enabling-remoting)
3. [One-to-One Remoting](#3-one-to-one-remoting)
4. [One-to-Many Remoting](#4-one-to-many-remoting)
5. [Sessions](#5-sessions)
6. [Security](#6-security)

---

## 1. Introduction to Remoting

### What is PowerShell Remoting?

PowerShell Remoting allows executing commands on remote computers using WS-Man protocol.

### Requirements

- Windows PowerShell 3.0+
- WinRM service enabled
- Network connectivity
- Appropriate permissions

### Protocols

| Protocol | Port | Description |
|----------|------|-------------|
| WinRM (WS-Man) | 5985/5986 | Default for PowerShell |
| SSH | 22 | Cross-platform |
| DCOM | Various | Legacy |

---

## 2. Enabling Remoting

### Enable-PSRemoting

```powershell
# Run on target computer (as Admin)
Enable-PSRemoting -Force

# Configure for workgroup
Enable-PSRemoting -SkipNetworkProfileCheck -Force
```

### Quick Configuration

```powershell
# Enable on remote computer (requires admin)
Invoke-Command -ComputerName Server01 -ScriptBlock {
    Enable-PSRemoting -Force
}
```

### Firewall Rules

```powershell
# Check WinRM service
Get-Service WinRM

# Start WinRM
Start-Service WinRM

# Quick test
Test-WSMan -ComputerName localhost
```

---

## 3. One-to-One Remoting

### Enter-PSSession

```powershell
# Start session to remote computer
Enter-PSSession -ComputerName Server01

# With credentials
Enter-PSSession -ComputerName Server01 -Credential (Get-Credential)

# Using saved credentials
$cred = Get-Credential
Enter-PSSession -ComputerName Server01 -Credential $cred
```

### Working in Session

```powershell
# You're now in remote session
[Server01]: PS C:\> Get-Process
[Server01]: PS C:\> Get-Service
[Server01]: PS C:\> Exit-PSSession
```

### Exit-PSSession

```powershell
# Leave remote session
Exit-PSSession
```

---

## 4. One-to-Many Remoting

### Invoke-Command

```powershell
# Execute on single computer
Invoke-Command -ComputerName Server01 -ScriptBlock {
    Get-Process
}

# Execute on multiple computers
Invoke-Command -ComputerName Server01, Server02 -ScriptBlock {
    Get-Service
}

# With credential
Invoke-Command -ComputerName Server01 -Credential $cred -ScriptBlock {
    Get-EventLog -LogName System -Newest 10
}
```

### ScriptBlock Variables

```powershell
# Pass local variables to remote
$localVar = "test"
Invoke-Command -ComputerName Server01 -ScriptBlock {
    param($var)
    Write-Host "Received: $var"
} -ArgumentList $localVar

# Or use $using:
$var = "test"
Invoke-Command -ComputerName Server01 -ScriptBlock {
    Write-Host "Using: $using:var"
}
```

### Parallel Execution

```powershell
# Execute on many computers
$computers = "Server01", "Server02", "Server03", "Server04"
Invoke-Command -ComputerName $computers -ScriptBlock {
    Get-CimInstance Win32_OperatingSystem
} -ThrottleLimit 10
```

---

## 5. Sessions

### New-PSSession

```powershell
# Create persistent session
$session = New-PSSession -ComputerName Server01

# Create with credential
$cred = Get-Credential
$session = New-PSSession -ComputerName Server01 -Credential $cred

# List sessions
Get-PSSession

# Remove session
Remove-PSSession $session
```

### Using Sessions

```powershell
# Execute on session
Invoke-Command -Session $session -ScriptBlock {
    Get-Service
}

# Enter session
Enter-PSSession -Session $session

# Disconnect and reconnect
Disconnect-PSSession -Session $session
Enter-PSSession -Session $session -Name "Session Name"
```

### Session Configuration

```powershell
# Create session with specific config
New-PSSession -ComputerName Server01 -ConfigurationName Microsoft.PowerShell

# Get session configurations
Get-PSSessionConfiguration
```

---

## 6. Security

### Credential Handling

```powershell
# Prompt for credential
$cred = Get-Credential

# Store encrypted credential
$cred | Export-Clixml C:\cred.xml
$cred = Import-Clixml C:\cred.xml

# Use for remote operations
Invoke-Command -ComputerName Server01 -Credential $cred -ScriptBlock {
    # code
}
```

### Security Best Practices

1. **Use HTTPS** when possible (port 5986)
2. **Kerberos authentication** for domain
3. **Encrypt credentials**
4. **Limit session access** with JEA
5. **Audit remoting** activity

### Constrained Language Mode

```powershell
# Check if in constrained mode
$ExecutionContext.LanguageMode
```

---

## Exercises

### Exercise 1: Enable Remoting
```powershell
# On a test VM:
# 1. Enable remoting
# 2. Test local connection
# 3. Test from another computer
```

### Exercise 2: Remote Commands
```powershell
# Create script that:
# 1. Connects to remote computer
# 2. Gets system info
# 3. Returns results
```

### Exercise 3: Parallel Execution
```powershell
# Execute command on 5 computers
# Collect and aggregate results
```

---

## Additional Resources

### Official Documentation
- [about_Remote](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_remote)

### Previous Module
[Module 13: Modules and Snap-ins](../13-modules/README.md)

### Next Module
[Module 15: CIM and WMI](../15-cim-wmi/README.md)
