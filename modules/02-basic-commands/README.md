# Module 2: Basic Commands and Cmdlets

## Learning Objectives
By the end of this module, you will:
- Master the Verb-Noun cmdlet naming convention
- Use common PowerShell cmdlets effectively
- Understand cmdlet parameters and how to use them
- Work with aliases and shortcuts
- Understand PowerShell output (objects vs text)
- Use tab completion and command history

## Table of Contents
1. [Understanding Cmdlets](#1-understanding-cmdlets)
2. [Common File System Cmdlets](#2-common-file-system-cmdlets)
3. [Working with Processes](#3-working-with-processes)
4. [Working with Services](#4-working-with-services)
5. [Understanding Parameters](#5-understanding-parameters)
6. [Aliases](#6-aliases)
7. [Output Formatting](#7-output-formatting)
8. [Tab Completion](#8-tab-completion)
9. [Command History](#9-command-history)
10. [Common Parameters](#10-common-parameters)
11. [Exercises](#exercises)

---

## 1. Understanding Cmdlets

### What is a Cmdlet?

A **cmdlet** (pronounced "command-let") is a lightweight command used in PowerShell. Cmdlets follow the **Verb-Noun** naming convention.

### Anatomy of a Cmdlet

```
Verb-Noun
   |    |
 Get  -Process
```

| Part | Purpose |
|------|---------|
| **Verb** | Indicates the action (Get, Set, New, Remove, etc.) |
| **Noun** | Identifies the resource (Process, Service, File, etc.) |
| **Dash** | Separates Verb from Noun |

### Verb Categories

#### Data Commands
| Verb | Meaning | Example |
|------|---------|---------|
| Get | Retrieve data | `Get-Process` |
| Set | Change data | `Set-Location` |
| New | Create something | `New-Item` |
| Remove | Delete something | `Remove-Item` |
| Copy | Copy something | `Copy-Item` |
| Move | Move something | `Move-Item` |
| Rename | Change name | `Rename-Item` |

#### Action Commands
| Verb | Meaning | Example |
|------|---------|---------|
| Start | Begin something | `Start-Service` |
| Stop | End something | `Stop-Process` |
| Restart | Stop then start | `Restart-Service` |
| Resume | Continue | `Resume-Service` |
| Suspend | Pause | `Suspend-Service` |

#### Communication Commands
| Verb | Meaning | Example |
|------|---------|---------|
| Out | Send output | `Out-File` |
| Write | Write output | `Write-Host` |
| Read | Read input | `Read-Host` |
| Send | Send data | `Send-MailMessage` |

### Approved Verbs

PowerShell maintains a list of approved verbs. Using unapproved verbs generates a warning:

```powershell
# This generates a warning
function Get-Stuff {
    # code
}
```

Check approved verbs:
```powershell
Get-Verb
```

---

## 2. Common File System Cmdlets

### Navigation Cmdlets

#### Get-Location
Shows your current directory:
```powershell
Get-Location
```

**Output:**
```
Path
----
C:\Users\YourName
```

#### Set-Location
Change to a different directory:
```powershell
Set-Location C:\Windows
Set-Location ..\
Set-Location \
Set-Location ~
```

**Shorthand:**
```powershell
sl C:\Windows    # Set-Location
cd ..\Documents  # Change to relative path
```

#### Push-Location / Pop-Location
Save and restore location:
```powershell
Push-Location C:\Windows
Push-Location C:\Program Files
Pop-Location  # Returns to C:\Windows
Pop-Location  # Returns to original
```

### File Listing Cmdlets

#### Get-ChildItem
List files and folders:
```powershell
# List current directory
Get-ChildItem

# List with details
Get-ChildItem | Format-List *

# List including hidden files
Get-ChildItem -Force

# List specific directory
Get-ChildItem C:\Windows

# List only files
Get-ChildItem -File

# List only directories
Get-ChildItem -Directory

# Recursive listing
Get-ChildItem -Recurse

# Filter by name
Get-ChildItem -Name
Get-ChildItem -Filter *.txt
Get-ChildItem -Include *.txt,*.log

# Exclude items
Get-ChildItem -Exclude *.tmp
```

**Aliases:**
```powershell
Get-ChildItem    # Full name
gci              # Short alias
ls               # Linux/Unix style
dir              # Windows style
```

### File Operations

#### New-Item
Create files and folders:
```powershell
# Create a directory
New-Item -ItemType Directory -Path C:\Test

# Create a file
New-Item -ItemType File -Path C:\Test\file.txt

# Create with content
New-Item -ItemType File -Path C:\Test\file.txt -Content "Hello World"
```

**Shorthand:**
```powershell
mkdir C:\NewFolder
ni file.txt
```

#### Copy-Item
Copy files and folders:
```powershell
# Copy a file
Copy-Item -Path C:\source\file.txt -Destination C:\dest\

# Copy and rename
Copy-Item -Path C:\source\file.txt -Destination C:\dest\newfile.txt

# Copy folder contents
Copy-Item -Path C:\source\* -Destination C:\dest\ -Recurse
```

#### Move-Item
Move files and folders:
```powershell
# Move a file
Move-Item -Path C:\source\file.txt -Destination C:\dest\

# Rename using move
Move-Item -Path C:\oldname.txt -Destination C:\newname.txt
```

#### Remove-Item
Delete files and folders:
```powershell
# Delete a file
Remove-Item C:\Test\file.txt

# Delete folder
Remove-Item C:\Test -Recurse

# Force delete read-only files
Remove-Item C:\Test\file.txt -Force

# Delete without confirmation
Remove-Item C:\Test\* -Recurse -Force
```

#### Test-Path
Check if path exists:
```powershell
Test-Path C:\Windows
Test-Path C:\Nonexistent

# More checks
Test-Path C:\file.txt -PathType Leaf      # Is it a file?
Test-Path C:\folder -PathType Container   # Is it a directory?
```

### Reading and Writing Files

#### Get-Content
Read file content:
```powershell
# Read entire file
Get-Content C:\file.txt

# Read first N lines
Get-Content C:\file.txt -TotalCount 10

# Read last N lines
Get-Content C:\file.txt -Tail 10

# Read with encoding
Get-Content C:\file.txt -Encoding UTF8
```

**Alias:** `cat` (Linux style)

#### Set-Content
Write content to file:
```powershell
# Write text to file
Set-Content -Path C:\file.txt -Value "Hello World"

# Overwrite existing content
Set-Content -Path C:\file.txt -Value "New content"
```

#### Add-Content
Append to file:
```powershell
Add-Content -Path C:\file.txt -Value "Appended line"
```

---

## 3. Working with Processes

### Get-Process

Retrieve running processes:
```powershell
# Get all processes
Get-Process

# Get specific process
Get-Process -Name notepad

# Get multiple processes
Get-Process -Name notepad,chrome,code

# Using wildcard
Get-Process -Name "notepad*"

# Get process by ID
Get-Process -Id 1234
```

**Aliases:**
```powershell
Get-Process      # Full name
gps              # Short alias
ps               # Unix style
```

### Process Properties

Common properties:
```powershell
Get-Process | Select-Object Name, Id, CPU, WorkingSet, CPU
```

| Property | Description |
|---------|-------------|
| Name | Process name |
| Id | Process ID |
| CPU | Processor time |
| WorkingSet | Memory usage |
| Path | Executable path |
| Company | Company name |
| StartTime | When process started |

### Stopping Processes

#### Stop-Process
```powershell
# Stop by name
Stop-Process -Name notepad

# Stop by ID
Stop-Process -Id 1234

# Force stop
Stop-Process -Name notepad -Force

# Stop without confirmation
Stop-Process -Name notepad -Confirm:$false
```

**Aliases:**
```powershell
Stop-Process    # Full name
kill            # Unix style
spps            # Short alias
```

### Starting Processes

#### Start-Process
```powershell
# Start notepad
Start-Process notepad

# Start with arguments
Start-Process notepad -ArgumentList "C:\file.txt"

# Start minimized
Start-Process notepad -WindowStyle Minimized

# Start maximized
Start-Process notepad -WindowStyle Maximized

# Start and wait
Start-Process notepad -Wait

# Start as administrator
Start-Process notepad -Verb RunAs
```

### Waiting for Processes

#### Wait-Process
```powershell
# Wait for notepad to close
Start-Process notepad
Wait-Process -Name notepad
Write-Host "Notepad closed"
```

### Process Examples

#### Find High CPU Processes
```powershell
Get-Process | Sort-Object CPU -Descending | Select-Object -First 10
```

#### Find Processes by Memory Usage
```powershell
Get-Process | Sort-Object WorkingSet -Descending | Select-Object -First 10
```

#### Check if Process is Running
```powershell
if (Get-Process -Name notepad -ErrorAction SilentlyContinue) {
    Write-Host "Notepad is running"
} else {
    Write-Host "Notepad is not running"
}
```

---

## 4. Working with Services

### Get-Service

List services:
```powershell
# Get all services
Get-Service

# Get specific service
Get-Service -Name wuauserv

# Get services by name pattern
Get-Service -Name "Win*"

# Get multiple services
Get-Service -Name wuauserv, bits, eventlog
```

**Aliases:**
```powershell
Get-Service    # Full name
gsv            # Short alias
```

### Service Properties

Common properties:
```powershell
Get-Service | Select-Object Name, DisplayName, Status, StartType
```

| Property | Description |
|---------|-------------|
| Name | Service name |
| DisplayName | Friendly name |
| Status | Running, Stopped, etc. |
| StartType | Automatic, Manual, Disabled |

### Service Status Values

| Status | Meaning |
|--------|---------|
| Running | Service is running |
| Stopped | Service is stopped |
| Paused | Service is paused |
| StartPending | Service is starting |
| StopPending | Service is stopping |

### Service StartType Values

| StartType | Meaning |
|-----------|---------|
| Automatic | Starts automatically at boot |
| Automatic (Delayed) | Starts after boot |
| Manual | Starts when needed |
| Disabled | Cannot start automatically |

### Service Management Cmdlets

#### Start-Service
```powershell
# Start by name
Start-Service -Name wuauserv

# Start without feedback
Start-Service -Name wuauserv -NoDisplay

# Start multiple
Start-Service -Name wuauserv, bits
```

#### Stop-Service
```powershell
Stop-Service -Name wuauserv
Stop-Service -Name "Windows Update"
```

#### Restart-Service
```powershell
Restart-Service -Name wuauserv
```

#### Set-Service
Change service properties:
```powershell
# Change start type
Set-Service -Name wuauserv -StartupType Automatic

# Change description (requires registry)
```

### Filtering Services

#### By Status
```powershell
# Running services only
Get-Service | Where-Object {$_.Status -eq 'Running'}

# Stopped services only
Get-Service | Where-Object {$_.Status -eq 'Stopped'}

# Using shorthand
Get-Service | Where-Object Status -eq 'Running'
Get-Service | ? Status -eq 'Running'
```

#### By StartType
```powershell
# Automatic services
Get-Service | Where-Object StartType -eq 'Automatic'

# Disabled services
Get-Service | Where-Object StartType -eq 'Disabled'
```

---

## 5. Understanding Parameters

### Parameter Syntax

```powershell
Verb-Noun -ParameterName ParameterValue
Get-Process -Name notepad
Get-ChildItem -Path C:\Windows -Recurse
```

### Parameter Types

#### Positional Parameters
Parameters without names (by position):
```powershell
# These are equivalent
Get-Process notepad
Get-Process -Name notepad
```

#### Named Parameters
Parameters with explicit names:
```powershell
Get-Process -Name notepad -ComputerName Server01
```

### Common Parameter Patterns

#### Switch Parameters
No value needed (true/false):
```powershell
Get-ChildItem -Recurse
Get-ChildItem -Force
Get-Process -FileVersionInfo
```

#### Value Parameters
Require a value:
```powershell
Get-Process -Name notepad
Get-Service -Name wuauserv
```

### Getting Parameter Information

```powershell
# Get all parameters for a cmdlet
Get-Help Get-Process -Parameter *

# Get specific parameter help
Get-Help Get-Process -Parameter Name

# Get parameter sets
(Get-Command Get-Process).ParameterSets
```

### Parameter Validation

PowerShell validates parameters automatically:

```powershell
# Range validation
Get-Process -Id 1,2,3

# Pattern matching
Get-ChildItem -Filter *.txt

# Set validation
Get-Command -Verb Get  # Verb must be approved verb
```

---

## 6. Aliases

### What are Aliases?

Aliases are shortcuts for cmdlets or commands.

### Built-in Aliases

#### File System Aliases
```powershell
Get-ChildItem    # gci, ls, dir
Set-Location     # sl, cd, chdir
Get-Location     # gl, pwd
Copy-Item        # cpi, cp, copy
Move-Item        # mpi, mv, move
Remove-Item      # ri, rm, del, rd
New-Item         # ni, md, mkdir
Rename-Item      # rni, ren
```

#### Process Aliases
```powershell
Get-Process      # gps, ps
Stop-Process     # spps, kill
```

#### Service Aliases
```powershell
Get-Service      # gsv
```

#### Other Aliases
```powershell
Get-Content      # cat, gc
Set-Content     # sc
Where-Object    # where, ?
Select-Object   # select
ForEach-Object  # foreach, %
Sort-Object     # sort
Measure-Object  # measure
```

### Getting Alias Information

```powershell
# List all aliases
Get-Alias

# Get alias for a cmdlet
Get-Alias -Definition Get-Process

# Get cmdlet for an alias
Get-Alias -Name gps
```

### Creating Aliases

#### Temporary Alias
```powershell
Set-Alias -Name np -Value notepad
```

#### Session Alias (add to profile)
```powershell
Set-Alias -Name np -Value notepad -Scope Global
```

### Creating Function Aliases

Better for parameters:
```powershell
function notepad-plus {
    notepad++.exe $args
}
Set-Alias -Name npp -Value notepad-plus
```

### Alias Best Practices

1. **Avoid aliases in scripts** - They reduce readability
2. **Use aliases in interactive sessions** - Speed up typing
3. **Comment complex aliases** - Help others understand

---

## 7. Output Formatting

### Formatting Cmdlets

#### Format-List
Display as list:
```powershell
Get-Process | Format-List *
Get-Service | Format-List Name, Status
```

#### Format-Table
Display as table:
```powershell
Get-Process | Format-Table Name, Id, CPU
Get-Service | Format-Table Name, Status, StartType
```

#### Format-Wide
Single column:
```powershell
Get-Process | Format-Wide Name
Get-Process | Format-Wide -Column 3
```

### Auto-Formatting

PowerShell chooses format automatically:
```powershell
# Object with 4 or fewer properties -> Table
# More than 4 properties -> List
```

### Out-Cmdlets

#### Out-Host
Display on screen:
```powershell
Get-Process | Out-Host
```

#### Out-File
Save to file:
```powershell
Get-Process | Out-File C:\processes.txt
Get-Process | Out-File C:\processes.txt -Width 200
```

#### Out-Null
Discard output:
```powershell
Get-Process | Out-Null
```

#### Out-String
Convert to string:
```powershell
Get-Process | Select-Object -First 1 | Out-String
```

### Displaying Output

#### Write-Host
Write directly to host (no pipeline):
```powershell
Write-Host "Hello World"
Write-Host "Value is: $value" -ForegroundColor Green
Write-Host "Warning!" -ForegroundColor Yellow
Write-Host "Error!" -ForegroundColor Red
```

**NOTE:** Don't use Write-Host for data output (breaks pipeline).

#### Write-Output
Send to pipeline:
```powershell
Write-Output "Hello"
"Hello" | Write-Output
```

---

## 8. Tab Completion

### Basic Tab Completion

Press **Tab** to auto-complete:
```powershell
Get-Pro<tab>      # Completes to Get-Process
Get-Service -N<tab> # Completes parameter names
Get-Service -Name w<tab>  # Completes service names
```

### Wildcard Tab Completion

```powershell
Get-*<tab>        # Shows all Get-* cmdlets
*-Process<tab>    # Shows all *-Process cmdlets
```

### Parameter Value Completion

```powershell
Get-Service -Name <tab>   # Shows service names
Stop-Service -Name <tab>  # Shows running services
Set-Location <tab>        # Shows directory names
```

### Custom Tab Completion

```powershell
function Get-Server {
    param(
        [Parameter(Mandatory=$true)]
        [ValidateSet('Server1','Server2','Server3')]
        [string]$Name
    )
    # Tab completion shows only valid values
}
```

---

## 9. Command History

### Using History

#### Get-History
View command history:
```powershell
Get-History
```

**Alias:** `h`

#### Running History Commands

```powershell
# Run last command
Invoke-History

# Run by ID
Invoke-History 5

# Run previous command (shorthand)
!!
```

### PSReadLine (PowerShell 5+)

Enhanced command editing:

#### Moving Cursor
| Key | Action |
|-----|--------|
| Left/Right | Move cursor |
| Ctrl+Left/Right | Move by word |
| Home/End | Move to line start/end |

#### Editing
| Key | Action |
|-----|--------|
| Up/Down | Previous/Next command |
| Ctrl+R | Search history |
| Ctrl+C | Cancel |
| Ctrl+Z | Undo |

#### History Search (Ctrl+R)
```powershell
# Press Ctrl+R
# Type to search
# Press Enter to run
```

### Saving History

```powershell
# View history file
$historyPath = (Get-PSReadLineOption).HistorySavePath

# Clear history
Clear-History
```

---

## 10. Common Parameters

Every cmdlet supports **Common Parameters**:

| Parameter | Description |
|-----------|-------------|
| `-Verbose` | Show detailed operations |
| `-Debug` | Show debug messages |
| `-ErrorAction` | How to handle errors |
| `-WarningAction` | How to handle warnings |
| `-WhatIf` | Preview without executing |
| `-Confirm` | Prompt before executing |
| `-ErrorVariable` | Store errors in variable |
| `-OutVariable` | Store output in variable |

### ErrorAction

```powershell
Get-Process -Name Nonexistent -ErrorAction SilentlyContinue
Get-Process -Name Nonexistent -ErrorAction Stop
Get-Process -Name Nonexistent -ErrorAction Continue
```

**Shorthand:** `-EA`

### WhatIf

Preview changes:
```powershell
Remove-Item C:\test.txt -WhatIf
Stop-Service -Name wuauserv -WhatIf
```

### Confirm

Prompt before action:
```powershell
Remove-Item C:\test.txt -Confirm
Stop-Service -Name wuauserv -Confirm
```

### Verbose

Show detailed output:
```powershell
Get-Process -Verbose
Copy-Item -Path C:\file.txt -Destination C:\dest\ -Verbose
```

---

## Module Summary

### Key Takeaways

1. **Verb-Noun convention** - All cmdlets follow this pattern
2. **Aliases exist** - But avoid them in scripts
3. **Parameters** - Control cmdlet behavior
4. **Tab completion** - Speeds up typing
5. **History** - Access previous commands easily
6. **Common parameters** - Work across all cmdlets

### Commands Learned

| Command | Description |
|---------|-------------|
| `Get-ChildItem` | List files/folders (ls, dir) |
| `Set-Location` | Change directory (cd) |
| `Get-Process` | Get processes (ps) |
| `Stop-Process` | Stop a process (kill) |
| `Start-Process` | Start a program |
| `Get-Service` | Get services (gsv) |
| `Start-Service` | Start a service |
| `Stop-Service` | Stop a service |
| `Get-Content` | Read file (cat) |
| `Set-Content` | Write to file |
| `Get-Help` | Get command help |
| `Get-History` | View command history |

---

## Exercises

### Exercise 1: File System Basics
1. Navigate to your Documents folder
2. List all files (including hidden)
3. Create a new folder called "PowerShellTest"
4. Create a text file in that folder
5. List the contents
6. Delete the folder

### Exercise 2: Process Management
1. List all running processes
2. Find processes using more than 100MB memory
3. Start Notepad
4. Find Notepad process
5. Close Notepad

### Exercise 3: Service Management
1. List all running services
2. Find services set to start automatically
3. Get the Windows Update service status
4. Note: Don't stop critical services!

### Exercise 4: Working with Files
1. Create a file with some content
2. Read the content back
3. Add more content
4. Read specific lines
5. Delete the file

### Exercise 5: Parameters Practice
Try these variations:
```powershell
Get-Process | Select-Object -First 5
Get-ChildItem -Path C:\Windows -Filter *.exe
Get-Service -Name *update*
```

### Exercise 6: Formatting
Compare these outputs:
```powershell
Get-Service | Format-Table
Get-Service | Format-List
Get-Service | Format-Wide
```

### Exercise 7: History
1. View your command history
2. Re-run a previous command
3. Use Ctrl+R to search for a command

### Exercise 8: Challenge
Create a script that:
1. Lists the top 5 processes by memory usage
2. Lists the top 5 processes by CPU time
3. Lists running services with Automatic start type
4. Saves all output to a report file

---

## Additional Resources

### Official Documentation
- [Common Parameters](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_commonparameters)
- [Aliases](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_aliases)

### Previous Module
[Module 1: Getting Started](../01-getting-started/README.md)

### Next Module
[Module 3: Working with Providers and Drives](../03-providers-drives/README.md)
