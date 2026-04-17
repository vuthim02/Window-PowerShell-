# Module 1: Getting Started with PowerShell

## Learning Objectives
By the end of this module, you will:
- Understand what PowerShell is and its purpose
- Know how to launch PowerShell on your system
- Understand the difference between Windows PowerShell and PowerShell 7+
- Be able to check your PowerShell version
- Understand execution policies and their importance

## Table of Contents
1. [What is PowerShell?](#1-what-is-powershell)
2. [PowerShell vs Other Shells](#2-powershell-vs-other-shells)
3. [Finding and Launching PowerShell](#3-finding-and-launching-powershell)
4. [PowerShell Versions](#4-powershell-versions)
5. [Development Environments](#5-development-environments)
6. [Checking Your Version](#6-checking-your-version)
7. [Execution Policies](#7-execution-policies)
8. [First Commands](#8-first-commands)
9. [Getting Help](#9-getting-help)
10. [Exercises](#exercises)

---

## 1. What is PowerShell?

PowerShell is a **cross-platform task automation solution** made up of three components:

### Command-Line Shell
- Modern command shell with the best features from other shells
- Unlike traditional shells that work with text, PowerShell works with **.NET objects**
- Includes robust command-line history
- Tab completion and command prediction
- Customizable prompt and colors

### Scripting Language
- Built on the .NET Common Language Runtime (CLR)
- All inputs and outputs are .NET objects
- No need to parse text output to extract information
- Commonly used for automating system management
- Used to build, test, and deploy solutions in CI/CD environments

### Configuration Management Framework
- PowerShell Desired State Configuration (DSC)
- Declarative configuration management
- Works on Windows, Linux, and macOS

### Key Characteristics

| Feature | Description |
|---------|-------------|
| Object-Oriented | Works with .NET objects, not plain text |
| Verb-Noun Cmdlets | Consistent naming convention (e.g., `Get-Process`) |
| Provider Model | Access to multiple data stores (File System, Registry, etc.) |
| Pipeline Support | Chain commands together for complex operations |
| Extensible | Large ecosystem of modules for different technologies |

---

## 2. PowerShell vs Other Shells

### Comparison Table

| Feature | PowerShell | Command Prompt | Bash |
|---------|------------|---------------|------|
| Output Type | Objects | Text | Text |
| Object Manipulation | Native | Requires parsing | Requires parsing |
| Cross-Platform | Yes (7+) | No | Yes |
| Variables | `$var` | `%var%` | `$var` |
| Script Extension | `.ps1` | `.bat`, `.cmd` | `.sh` |
| History | Yes | Limited | Yes |
| Tab Completion | Advanced | Basic | Yes |
| Built on | .NET | N/A | Unix |

### Why PowerShell?

1. **Object-Based Output**: Unlike text-based shells, PowerShell returns structured objects that you can manipulate directly
2. **Consistent Syntax**: Verb-Noun pattern makes commands predictable
3. **Powerful Pipeline**: Chain cmdlets to perform complex operations easily
4. **System Administration**: Designed specifically for Windows administration
5. **Automation**: Excellent for scripting repetitive tasks

---

## 3. Finding and Launching PowerShell

### Windows 10/11

#### Method 1: Search Bar
1. Click the **Start** button or press **Windows key**
2. Type **PowerShell**
3. Select **Windows PowerShell** or **PowerShell**

#### Method 2: Run Dialog
1. Press **Windows key + R**
2. Type `powershell` or `pwsh` (for PowerShell 7+)
3. Press **Enter**

#### Method 3: Context Menu
1. Press **Shift + Right-click** in any folder
2. Select **"Open PowerShell window here"** or **"Open Linux shell here"**

### Running as Administrator

**Why run as Administrator?**
- Access system-wide settings
- Manage services
- Install modules
- Access protected areas

**How to Run as Administrator:**
1. Search for PowerShell
2. Right-click on **Windows PowerShell**
3. Select **"Run as administrator"**
4. Click **Yes** on the User Account Control prompt

### Pinning to Taskbar
1. Right-click PowerShell shortcut
2. Select **Pin to taskbar**

---

## 4. PowerShell Versions

### Windows PowerShell (5.1)
- Pre-installed on Windows 10/11
- Windows-only
- Built on .NET Framework
- Limited to Windows-specific features

### PowerShell 7+ (Cross-Platform)
- Cross-platform (Windows, Linux, macOS)
- Built on .NET Core
- More cmdlets and features
- Regular updates

### Version Table

| Version | Release Date | Platform | .NET |
|---------|-------------|----------|------|
| PowerShell 5.1 | 2017 | Windows | .NET Framework |
| PowerShell 6.0 | 2018 | Cross-platform | .NET Core |
| PowerShell 7.0 | 2020 | Cross-platform | .NET Core 3.1 |
| PowerShell 7.2+ | 2021+ | Cross-platform | .NET 6+ |
| PowerShell 7.4 | 2024 | Cross-platform | .NET 8 |

### Installing PowerShell 7+

#### Windows (winget)
```powershell
winget install Microsoft.PowerShell
```

#### Windows (MSI)
1. Download from https://github.com/PowerShell/PowerShell/releases
2. Run the MSI installer

#### Linux (Ubuntu)
```bash
# Install the release package
sudo apt-get update
sudo apt-get install -y powershell

# Launch PowerShell
pwsh
```

#### macOS
```bash
# Using Homebrew
brew install powershell/tap/powershell

# Launch PowerShell
pwsh
```

---

## 5. Development Environments

### PowerShell ISE (Integrated Scripting Environment)
- Built into Windows
- **NOTE**: Microsoft no longer updates the ISE
- Only works with Windows PowerShell 5.1
- Basic script editing features

### Visual Studio Code (Recommended)

**Why VS Code?**
- Cross-platform
- Active development
- Rich extension ecosystem
- IntelliSense for PowerShell
- Integrated terminal

#### Installing VS Code PowerShell Extension
1. Open VS Code
2. Press **Ctrl+Shift+X** (Extensions)
3. Search for **"PowerShell"**
4. Install **PowerShell** extension by Microsoft

#### VS Code PowerShell Settings
```json
{
    "powershell.codeFormatting.preset": "OTBS",
    "powershell.scriptAnalysis.enable": true,
    "powershell.integratedConsole.showOnStartup": false
}
```

### Other Editors
- **Sublime Text** - PowerShell syntax highlighting
- **Notepad++** - Basic PowerShell support
- **ISE** - Legacy (not recommended)

---

## 6. Checking Your Version

### Using $PSVersionTable

```powershell
$PSVersionTable
```

**Output:**
```
Name                           Value
----                           -----
PSVersion                      5.1.22621.1
PSEdition                      Desktop
PSCompatibleVersions           {1.0, 2.0, 3.0, 4.0...}
BuildVersion                   10.0.22621.1
CLRVersion                     4.0.30319.42000
PSPlatform                    Win32NT
PSEmail                        null
PSSnapins                     {}
PSCompatibleVersions           1.0, 2.0, 3.0, 4.0...
```

### Key Properties

| Property | Description |
|----------|-------------|
| PSVersion | PowerShell version number |
| PSEdition | "Desktop" or "Core" |
| BuildVersion | Build number |
| CLRVersion | .NET CLR version |
| PSPlatform | Platform (Win32NT, Linux, Darwin) |

### Using $PSVersionTable.PSVersion

```powershell
$PSVersionTable.PSVersion
```

**Output:**
```
Major  Minor  Build  Revision
-----  -----  -----  --------
5      1      22621  1
```

### Checking for PowerShell 7+

```powershell
if ($PSVersionTable.PSVersion.Major -ge 7) {
    Write-Host "PowerShell 7 or later detected"
} else {
    Write-Host "Windows PowerShell 5.1 detected"
}
```

### Determining Edition

```powershell
# Check PSEdition
$PSVersionTable.PSEdition

# Check if running Core
$IsCoreCLR
```

---

## 7. Execution Policies

### What Are Execution Policies?

Execution policies are a **safety feature** that controls the conditions under which PowerShell loads configuration files and runs scripts.

**Important**: Execution policies are NOT a security boundary. A determined user can bypass them.

### Policy Types

| Policy | Description |
|--------|-------------|
| **Restricted** | No scripts can run. Default for Windows clients. |
| **AllSigned** | Scripts must be signed by a trusted publisher. |
| **RemoteSigned** | Locally created scripts can run; downloaded scripts must be signed. |
| **Unrestricted** | All scripts can run. Warning for downloaded scripts. |
| **Bypass** | Nothing is blocked. No warnings. |
| **Undefined** | No policy set. Inherits from Group Policy. |

### Default Policies

| Windows Version | Default Policy |
|-----------------|----------------|
| Windows 10/11 Client | Restricted |
| Windows Server | RemoteSigned |

### Checking Execution Policy

```powershell
Get-ExecutionPolicy
```

### Viewing All Scope Policies

```powershell
Get-ExecutionPolicy -List
```

**Output:**
```
Scope          ExecutionPolicy
-----          ---------------
MachinePolicy  Undefined
UserPolicy     Undefined
Process        Undefined
CurrentUser    Undefined
LocalMachine   RemoteSigned
```

### Execution Policy Scopes

| Scope | Description |
|-------|-------------|
| MachinePolicy | Set by Group Policy for all users |
| UserPolicy | Set by Group Policy for current user |
| Process | Affects only current PowerShell session |
| CurrentUser | Affects only current user |
| LocalMachine | Affects all users on computer |

### Changing Execution Policy

#### Current User (Recommended)
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

#### Current Session Only
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process
```

#### Using Bypass for Current Session
```powershell
powershell.exe -ExecutionPolicy Bypass -File script.ps1
```

### Bypassing Execution Policy

**For running scripts:**
```powershell
powershell.exe -ExecutionPolicy Bypass -File C:\Scripts\script.ps1
```

**For interactive session:**
```powershell
powershell.exe -ExecutionPolicy Bypass
```

**Using the pipeline:**
```powershell
Get-Content script.ps1 | PowerShell.exe -NoProfile -
```

### Best Practices

1. **Use RemoteSigned** for development
2. **Use AllSigned** for production
3. **Never use Unrestricted** in production
4. Use **digital signatures** for scripts
5. Document any execution policy changes

---

## 8. First Commands

### Let's Start!

Open PowerShell and try these commands:

#### Getting System Information
```powershell
Get-ComputerInfo
```

#### Getting Current Date/Time
```powershell
Get-Date
```

#### Getting Current Location
```powershell
Get-Location
```

#### Listing Files
```powershell
Get-ChildItem
```

#### Getting Running Processes
```powershell
Get-Process
```

#### Getting Services
```powershell
Get-Service
```

### Understanding Cmdlet Names

PowerShell cmdlets follow a **Verb-Noun** pattern:
- **Verb**: What the command does (Get, Set, New, Remove, Start, Stop)
- **Noun**: What it acts upon (Process, Service, File, Folder)

### Common Verbs

| Verb | Action |
|------|--------|
| Get | Retrieve data |
| Set | Change data |
| New | Create something |
| Remove | Delete something |
| Start | Begin something |
| Stop | End something |
| Restart | Stop and start |
| Write | Output data |
| Read | Input data |
| Test | Verify something |
| Invoke | Execute something |
| Export | Save to file |
| Import | Load from file |

---

## 9. Getting Help

### Update Help System

Before using help, update the help files:

```powershell
# Update help for all modules (requires admin)
Update-Help

# Update help for specific module
Update-Help -Module Microsoft.PowerShell.Core

# Suppress progress bar
Update-Help -ErrorAction SilentlyContinue
```

### Using Get-Help

#### Basic Help
```powershell
Get-Help Get-Process
```

#### Detailed Help
```powershell
Get-Help Get-Process -Detailed
```

#### Full Help
```powershell
Get-Help Get-Process -Full
```

#### Examples Only
```powershell
Get-Help Get-Process -Examples
```

#### Online Help
```powershell
Get-Help Get-Process -Online
```

### Understanding Help Output

```powershell
Get-Help Get-Process
```

**Output Structure:**
```
NAME
    Get-Process

SYNOPSIS
    Gets the processes that are running on the local computer...

SYNTAX
    Get-Process [[-Name] <String[]>] [-ComputerName <String[]>]
    ...

DESCRIPTION
    The Get-Process cmdlet gets the processes on a local computer...

PARAMETERS
    -Name <String[]>
        Specifies one or more processes...

    -ComputerName <String[]>
        Specifies the target computers...

RELATED LINKS
    Online Version: https://go.microsoft.com/fwlink/?LinkID=113324
    Start-Process
    Stop-Process
    Wait-Process

REMARKS
    To see the examples, type: "get-help Get-Process -examples".
```

### Using Get-Command

#### List All Commands
```powershell
Get-Command
```

#### List Commands by Verb
```powershell
Get-Command -Verb Get
```

#### List Commands by Noun
```powershell
Get-Command -Noun Service
```

#### Find Specific Module Commands
```powershell
Get-Command -Module Microsoft.PowerShell.Management
```

### Using Get-Member

See what properties and methods are available:

```powershell
Get-Process | Get-Member
```

---

## 10. Module Summary

### Key Takeaways

1. **PowerShell is object-oriented** - Unlike text-based shells, it works with .NET objects
2. **Verb-Noun naming** - All cmdlets follow this pattern (Get-Process, Stop-Service)
3. **Two main versions** - Windows PowerShell 5.1 (Windows) and PowerShell 7+ (cross-platform)
4. **Execution policies** - Safety feature for controlling script execution
5. **Get-Help is essential** - Always use help to learn about cmdlets

### Commands Learned

| Command | Description |
|---------|-------------|
| `$PSVersionTable` | Display PowerShell version info |
| `Get-ExecutionPolicy` | Show current execution policy |
| `Set-ExecutionPolicy` | Change execution policy |
| `Get-Help` | Display help for cmdlets |
| `Get-Command` | List available commands |
| `Get-Member` | Show object properties/methods |
| `Update-Help` | Update help files |

### What's Next?

In Module 2, we will explore:
- Common cmdlets in detail
- Working with parameters
- Understanding output
- Tab completion and shortcuts
- Aliases

---

## Exercises

### Exercise 1: Launch PowerShell
1. Launch PowerShell as a regular user
2. Launch PowerShell as Administrator
3. Note the difference in the title bar

### Exercise 2: Check Your Version
Run the following and record your results:
```powershell
$PSVersionTable
$PSVersionTable.PSVersion
$PSVersionTable.PSEdition
```

### Exercise 3: Check Execution Policy
1. Check your current execution policy
2. Check all scope policies
3. Note which scopes have defined policies

### Exercise 4: Update Help
```powershell
Update-Help -ErrorAction SilentlyContinue
```

### Exercise 5: Explore Commands
1. List all commands with `Get-Command | Measure-Object`
2. List all Get commands: `Get-Command -Verb Get | Measure-Object`
3. List all Service-related commands: `Get-Command -Noun Service`

### Exercise 6: Get Help
1. Get help for `Get-ChildItem`
2. Read all examples
3. Get help for `Get-Service` with `-Detailed`

### Exercise 7: First Outputs
Run these commands and observe the output:
```powershell
Get-Date
Get-Location
Get-Process | Select-Object -First 5
Get-Service | Select-Object -First 5
```

### Exercise 8: Challenge
Create a script that displays:
- Your PowerShell version
- Current execution policy
- Number of running processes
- Number of running services

Save it as `system-info.ps1` and run it.

---

## Additional Resources

### Official Documentation
- [Getting Started with PowerShell](https://learn.microsoft.com/en-us/powershell/scripting/learn/ps101/01-getting-started)
- [What is PowerShell?](https://learn.microsoft.com/en-us/training/modules/introduction-to-powershell/)

### Video Reference
- [PowerShell For Beginners Full Course](https://youtu.be/UVUd9_k9C6A)

### Next Module
[Module 2: Basic Commands and Cmdlets](../02-basic-commands/README.md)
