# Module 26: Terminal Customization

## Learning Objectives
By the end of this module, you will:
- Customize PowerShell prompt
- Configure PSReadLine
- Set up Windows Terminal
- Create PowerShell profiles
- Customize colors and themes

## Table of Contents
1. [PowerShell Profiles](#1-powershell-profiles)
2. [PSReadLine Configuration](#2-psreadline-configuration)
3. [Windows Terminal](#3-windows-terminal)
4. [Prompt Customization](#4-prompt-customization)
5. [Color Schemes](#5-color-schemes)
6. [Exercises](#exercises)

---

## 1. PowerShell Profiles

### What is a Profile?

A script that runs when PowerShell starts.

### Profile Locations

```powershell
# Check profile paths
$PROFILE | Get-Member -MemberType NoteProperty

# All profiles
$PROFILE
$PROFILE.CurrentUserAllHosts
$PROFILE.AllUsersAllHosts
$PROFILE.CurrentUserCurrentHost
$PROFILE.AllUsersCurrentHost

# Check if profile exists
Test-Path $PROFILE

# Edit profile
code $PROFILE  # VS Code
notepad $PROFILE
```

### Creating a Profile

```powershell
# Create directory if needed
$profileDir = Split-Path $PROFILE -Parent
if (-not (Test-Path $profileDir)) {
    New-Item -ItemType Directory -Path $profileDir -Force
}

# Create profile
New-Item -ItemType File -Path $PROFILE -Force

# Edit with VS Code
code $PROFILE
```

### Profile Template

```powershell
# Requires -Version 5.1

# ============================================================================
# PowerShell Profile
# ============================================================================

# Set strict mode
Set-StrictMode -Version Latest

# Error handling
$ErrorActionPreference = 'Continue'

# PSReadLine options
if (Get-Module -ListAvailable -Name PSReadLine) {
    Import-Module PSReadLine
    
    Set-PSReadLineOption -PredictionSource History
    Set-PSReadLineOption -PredictionViewStyle ListView
    Set-PSReadLineOption -EditMode Windows
}

# Aliases
Set-Alias -Name ll -Value Get-ChildItem
Set-Alias -Name which -Value Get-Command

# Functions
function which {
    param([string]$Name)
    Get-Command -Name $Name -ErrorAction SilentlyContinue |
        Select-Object -ExpandProperty Source
}

# Custom prompt (see Prompt Customization section)
function Prompt {
    $location = Get-Location
    "PS $location> "
}

# Environment
$env:EDITOR = 'code'

Write-Host "Profile loaded!" -ForegroundColor Green
```

---

## 2. PSReadLine Configuration

### What is PSReadLine?

Advanced input editing module for PowerShell.

### Installation

```powershell
# Check if installed
Get-Module PSReadLine -ListAvailable

# Install (if needed)
Install-Module PSReadLine -Force -SkipPublisherCheck

# Import
Import-Module PSReadLine
```

### Key Bindings

```powershell
# View current key handlers
Get-PSReadLineKeyHandler

# Set key handler
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

# Vi mode
Set-PSReadLineOption -EditMode Vi

# Emacs mode (default)
Set-PSReadLineOption -EditMode Emacs
```

### Common Key Bindings

| Key | Function | Description |
|-----|----------|-------------|
| Up/Down | History navigation | Navigate history |
| Ctrl+R | Search history | Search command history |
| Ctrl+Space | List prediction | Show suggestions |
| Tab | Complete | Complete command |
| Ctrl+Z | Undo | Undo last edit |
| Ctrl+L | Clear screen | Clear screen |

### Prediction Settings

```powershell
# Enable predictions
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionSource Plugin -Plugins @{
    PredictionSourceHistory = @{
        Enable = $true
    }
}

# Set prediction view
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -PredictionViewStyle InlineView
```

### Syntax Highlighting

```powershell
# Custom token colors
Set-PSReadLineOption -Colors @{
    Command = 'Yellow'
    Parameter = 'Cyan'
    String = 'Green'
    Number = 'Magenta'
    Member = 'Blue'
    Variable = 'White'
    Comment = 'DarkGray'
    Keyword = 'Cyan'
}

# View available colors
Get-PSReadLineOption | Select-Object -ExpandProperty Colors
```

### Advanced Options

```powershell
# History options
Set-PSReadLineOption -HistorySearchCursorMovesToEnd
Set-PSReadLineOption -MaximumHistoryCount 10000

# Completion options
Set-PSReadLineOption -CompletionQueryItems 10
Set-PSReadLineOption -WordDelimiters ' ;:,.(){}[]<>'

# Error highlighting
Set-PSReadLineOption -ShowToolTips
Set-PSReadLineOption - DingStyle Terminal
```

---

## 3. Windows Terminal

### Installation

```powershell
# Via Microsoft Store
# Search "Windows Terminal"

# Via winget
winget install Microsoft.WindowsTerminal

# Via Chocolatey
choco install windows-terminal -y
```

### Settings Structure

```powershell
# Open settings
# Press Ctrl+, in Windows Terminal
# Or:
wt settings
```

### Settings.json Structure

```json
{
    "schemes": [],
    "profiles": {
        "defaults": {},
        "list": []
    },
    "actions": [],
    "keybindings": []
}
```

### Profile Configuration

```json
{
    "profiles": {
        "list": [
            {
                "guid": "{61c54bbd-c2c6-5271-96e7-009a87ff44bf}",
                "name": "Windows PowerShell",
                "commandline": "powershell.exe",
                "startingDirectory": "C:\\Users\\%USERNAME%",
                "icon": "ms-appx:///ProfileIcons/{61c54bbd-c2c6-5271-96e7-009a87ff44bf}.png",
                "colorScheme": "Campbell"
            },
            {
                "guid": "{574e775e-4f2a-5b96-ac1e-a2962a402336}",
                "name": "PowerShell 7",
                "commandline": "pwsh.exe",
                "startingDirectory": "C:\\Users\\%USERNAME%",
                "icon": "ms-appx:///ProfileIcons/pwsh.png"
            }
        ]
    }
}
```

### Color Schemes

```json
{
    "schemes": [
        {
            "name": "MyCustomScheme",
            "background": "#0C0C0C",
            "foreground": "#CCCCCC",
            "black": "#0C0C0C",
            "red": "#C50F1F",
            "green": "#13A10E",
            "yellow": "#C19C00",
            "blue": "#0037DA",
            "purple": "#881798",
            "cyan": "#3A96DD",
            "white": "#CCCCCC",
            "brightBlack": "#767676",
            "brightRed": "#E74856",
            "brightGreen": "#16C60C",
            "brightYellow": "#F9F1A5",
            "brightBlue": "#3B78FF",
            "brightPurple": "#B4009E",
            "brightCyan": "#61D6D6",
            "brightWhite": "#F2F2F2"
        }
    ]
}
```

### Key Bindings

```json
{
    "actions": [
        { "command": "copy", "keys": "ctrl+c" },
        { "command": "paste", "keys": "ctrl+v" },
        { "command": "newTab", "keys": "ctrl+t" },
        { "command": "closeTab", "keys": "ctrl+w" },
        { "command": "toggleFullscreen", "keys": "alt+enter" },
        {
            "command": {
                "action": "splitPane",
                "split": "auto",
                "splitMode": "duplicate"
            },
            "keys": "alt+shift+d"
        }
    ]
}
```

---

## 4. Prompt Customization

### Basic Prompt

```powershell
function Prompt {
    "$PWD> "
}
```

### Enhanced Prompt

```powershell
function Prompt {
    # Get current path
    $path = (Get-Location).Path
    
    # Shorten home directory
    $path = $path -replace "^$([regex]::Escape($HOME))", "~"
    
    # Git branch (if git repo)
    $gitBranch = ""
    if (Test-Path .git) {
        $gitBranch = " (" + (git branch --show-current) + ")"
    }
    
    # Admin indicator
    $admin = ""
    if ([Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.SecurityIdentifier]::new([Security.Principal.WellKnownSidType]::BuiltinAdministratorsSid, $null))) {
        $admin = " [ADMIN]"
    }
    
    # Build prompt
    "$path$gitBranch$admin> "
}
```

### PowerLine Style Prompt

```powershell
function Prompt {
    $lastCmd = Get-History -Count 1 -ErrorAction SilentlyContinue
    
    # Time
    $time = (Get-Date).ToString("HH:mm:ss")
    
    # User
    $user = $env:USERNAME
    
    # Host
    $host_name = $env:COMPUTERNAME.ToLower()
    
    # Path (shortened)
    $path = @{
        "$HOME" = "~"
        "$env:LOCALAPPDATA" = "%LOCALAPPDATA%"
    }
    $pwd = Get-Location
    foreach ($key in $path.Keys) {
        if ($pwd.Path -like "$key*") {
            $pwd = $path[$key] + $pwd.Path.Substring($key.Length)
            break
        }
    }
    
    # Git branch
    $gitBranch = ""
    if (Test-Path .git) {
        $gitBranch = "  " + (git branch --show-current)
    }
    
    # Exit code
    $exitCode = $?
    
    # Build prompt
    $prompt = " "
    $prompt += "$time "
    $prompt += "$user@$host_name "
    $prompt += "$pwd"
    $prompt += "$gitBranch"
    $prompt += " "
    $prompt += if ($exitCode) { "❯" } else { "❯❯" }
    
    # Colors (simplified)
    Write-Host -NoNewline $prompt -ForegroundColor Green
    
    return " "
}
```

### Oh-My-Posh Themes

```powershell
# Install Oh-My-Posh
Install-Module oh-my-posh -Force

# List themes
Get-PoshTheme

# Set theme
Set-PoshPrompt -Theme paradox

# Or in profile
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\paradox.omp.json" | Invoke-Expression
```

---

## 5. Color Schemes

### Console Colors

```powershell
# Get current colors
Get-Host | Select-Object -ExpandProperty PrivateData

# Set console colors (legacy)
[Console]::ForegroundColor = [ConsoleColor]::White
[Console]::BackgroundColor = [ConsoleColor]::DarkBlue

# Terminal color (modern)
Set-PSReadLineOption -Colors @{
    Emphasis = 'Cyan'
}
```

### Custom Functions

```powershell
# Color output function
function Write-Color {
    param(
        [string]$Text,
        [ConsoleColor]$Color = 'White'
    )
    Write-Host $Text -ForegroundColor $Color
}

# Usage
Write-Color -Text "Success!" -Color Green
Write-Color -Text "Warning!" -Color Yellow
Write-Color -Text "Error!" -Color Red
```

---

## Module Summary

### Key Takeaways

1. **Profiles** customize PowerShell startup
2. **PSReadLine** enhances input editing
3. **Windows Terminal** provides modern terminal experience
4. **Custom prompts** show useful information
5. **Color schemes** personalize the experience

### Key Files

| File | Purpose |
|------|---------|
| `$PROFILE` | Current user profile |
| `settings.json` | Windows Terminal settings |
| `PSReadLine` | Input configuration |

---

## Exercises

### Exercise 1: Profile Setup
```powershell
# 1. Check if profile exists
# 2. Create a profile
# 3. Add basic aliases and functions
```

### Exercise 2: PSReadLine
```powershell
# 1. Configure prediction
# 2. Set up custom key bindings
# 3. Configure syntax highlighting
```

### Exercise 3: Windows Terminal
```powershell
# 1. Install Windows Terminal
# 2. Configure multiple profiles
# 3. Create custom color scheme
```

### Exercise 4: Custom Prompt
```powershell
# 1. Create custom prompt
# 2. Add git branch support
# 3. Add admin indicator
```

---

## Additional Resources

### Official Documentation
- [about_Profiles](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_profiles)
- [PSReadLine](https://docs.microsoft.com/en-us/powershell/module/psreadline/)

### Video Reference
- [Your Terminal is Boring... Fix It](https://youtu.be/z3NpVq-y6jU)

### Previous Module
[Module 25: Advanced Scripting Patterns](../25-advanced-patterns/README.md)

### Next Module
[Module 27: Azure PowerShell](../27-azure-powershell/README.md)
