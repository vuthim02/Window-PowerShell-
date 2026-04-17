# Ultimate PowerShell Course

A comprehensive, hands-on course covering PowerShell from basics to advanced administration, scripting, and automation.

![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Linux%20%7C%20macOS-green)

## Course Overview

This course takes you from PowerShell beginner to advanced user. Learn everything from basic cmdlets to advanced topics like DSC, Azure automation, and CI/CD.

**Prerequisites:** Basic computer knowledge, Windows OS familiarity

---

## Getting Started

### Quick Start

```powershell
# Install PowerShell (Windows)
winget install Microsoft.PowerShell

# Check version
$PSVersionTable

# Get help
Get-Help Get-Process

# Run your first command
Get-Process | Select-Object -First 5
```

---

## Course Modules

### Foundation (Modules 1-7)
| Module | Topic | File |
|--------|-------|------|
| 1 | Getting Started | [README](modules/01-getting-started/README.md) |
| 2 | Basic Commands | [README](modules/02-basic-commands/README.md) |
| 3 | Providers & Drives | [README](modules/03-providers-drives/README.md) |
| 4 | Variables & Types | [README](modules/04-variables-data-types/README.md) |
| 5 | Operators | [README](modules/05-operators/README.md) |
| 6 | Arrays & Hashtables | [README](modules/06-arrays-hashtables/README.md) |
| 7 | Control Flow | [README](modules/07-control-flow/README.md) |

### Scripting (Modules 8-12)
| Module | Topic | File |
|--------|-------|------|
| 8 | Functions & Scripts | [README](modules/08-functions-scripts/README.md) |
| 9 | Error Handling | [README](modules/09-error-handling/README.md) |
| 10 | Files & Folders | [README](modules/10-files-folders/README.md) |
| 11 | Pipeline | [README](modules/11-pipeline/README.md) |
| 12 | Working with Objects | [README](modules/12-working-with-objects/README.md) |

### Administration (Modules 13-19)
| Module | Topic | File |
|--------|-------|------|
| 13 | Modules & Snap-ins | [README](modules/13-modules/README.md) |
| 14 | Remote Management | [README](modules/14-remoting/README.md) |
| 15 | CIM and WMI | [README](modules/15-cim-wmi/README.md) |
| 16 | Services & Processes | [README](modules/16-services-processes/README.md) |
| 17 | Registry | [README](modules/17-registry/README.md) |
| 18 | User Management & Security | [README](modules/18-user-security/README.md) |
| 19 | Active Directory | [README](modules/19-active-directory/README.md) |

### Advanced (Modules 20-28)
| Module | Topic | File |
|--------|-------|------|
| 20 | Desired State Configuration | [README](modules/20-dsc/README.md) |
| 21 | APIs and Web | [README](modules/21-apis-web/README.md) |
| 22 | Automation & Jobs | [README](modules/22-automation-jobs/README.md) |
| 23 | Testing with Pester | [README](modules/23-pester-testing/README.md) |
| 24 | Script Analysis & Best Practices | [README](modules/24-script-analysis/README.md) |
| 25 | Advanced Patterns | [README](modules/25-advanced-patterns/README.md) |
| 26 | Terminal Customization | [README](modules/26-terminal-customization/README.md) |
| 27 | Azure PowerShell | [README](modules/27-azure-powershell/README.md) |
| 28 | CI/CD and DevOps | [README](modules/28-cicd/README.md) |

---

## Learning Path

```
Beginner
├── Module 1: Getting Started
├── Module 2: Basic Commands
├── Module 3: Providers & Drives
├── Module 4: Variables & Types
├── Module 5: Operators
├── Module 6: Arrays & Hashtables
└── Module 7: Control Flow

Intermediate
├── Module 8: Functions & Scripts
├── Module 9: Error Handling
├── Module 10: Files & Folders
├── Module 11: Pipeline
├── Module 12: Working with Objects
├── Module 13: Modules
└── Module 14: Remote Management

Advanced
├── Module 15: CIM and WMI
├── Module 16-19: System Administration
├── Module 20: DSC
├── Module 21: APIs and Web
├── Module 22: Automation
├── Module 23: Testing
└── Module 24-25: Advanced Scripting

Professional
├── Module 26: Terminal Customization
├── Module 27: Azure PowerShell
└── Module 28: CI/CD and DevOps
```

---

## Practice Projects

### Beginner Projects
1. **System Information Script** - Gather and display system info
2. **File Organizer** - Organize files by extension
3. **Service Monitor** - Monitor running services
4. **User Report Generator** - Generate user activity reports

### Intermediate Projects
5. **Backup Script** - Automated backup solution
6. **AD User Provisioning** - Bulk user creation tool
7. **Log Parser** - Parse and analyze log files
8. **Server Health Dashboard** - Multi-server monitoring

### Advanced Projects
9. **Configuration Management** - DSC-based configuration
10. **Automated Deployment** - CI/CD pipeline scripts
11. **Security Auditing** - Comprehensive security checks
12. **Custom Module** - Build a reusable module

---

## Reference Materials

- [Quick Reference Guide](QUICK_REFERENCE.md)
- [Exercises Directory](exercises/README.md)

---

## Video References

| Video | Topic | Duration |
|-------|-------|----------|
| [PowerShell For Beginners](https://youtu.be/UVUd9_k9C6A) | Basics | Full Course |
| [Active Directory Essentials](https://youtu.be/-zDXTLiX_wk) | AD Admin | Full Course |
| [Learn PowerShell 2 Hours](https://youtu.be/ZOoCaWyifmI) | Quick Start | 2 Hours |
| [Advanced Scripting Part 1](https://youtu.be/fNzpcB7ODxQ) | Advanced | Full Course |
| [Advanced Scripting Part 2](https://youtu.be/UmdLzbDYReM) | Advanced | Full Course |
| [PowerShell Tools & Scripting](https://youtu.be/K4YDHFalAK8) | IDE Tools | Full Course |
| [Terminal Customization](https://youtu.be/z3NpVq-y6jU) | Terminal Setup | ~20 min |

---

## Key Commands Quick Reference

```powershell
# Navigation
Get-Location           # Current directory
Set-Location <path>    # Change directory
Get-ChildItem          # List files

# Information
Get-Date              # Current date/time
Get-Process           # Running processes
Get-Service           # Windows services
Get-ComputerInfo      # System info

# Help & Discovery
Get-Help <cmdlet>     # Get help
Get-Command           # List commands
Get-Member            # Object properties

# Objects
Where-Object          # Filter
Select-Object         # Choose properties
Sort-Object           # Sort
ForEach-Object        # Process items

# Files
Get-Content          # Read file
Set-Content          # Write file
Import-Csv           # Read CSV
Export-Csv           # Write CSV
ConvertTo-Json       # To JSON
ConvertFrom-Json     # From JSON

# System
Get-CimInstance      # WMI/CIM queries
Invoke-Command       # Remote execution
Start-Job            # Background job
```

---

## Community Resources

### Official
- [Microsoft Learn - PowerShell](https://learn.microsoft.com/en-us/powershell/)
- [PowerShell Documentation](https://docs.microsoft.com/en-us/powershell/scripting/overview)
- [PowerShell Gallery](https://www.powershellgallery.com/)

### Community
- [PowerShell.org](https://powershell.org/)
- [r/PowerShell](https://reddit.com/r/Powershell)
- [PowerShell Discord](https://discord.gg/powershell)

### Tools
- [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer)
- [Pester Testing](https://pester.dev/)

---

## Next Steps After Course

1. **Specialize** - Choose focus area (DevOps, AD, Azure, Security)
2. **Contribute** - Contribute to PowerShell projects on GitHub
3. **Teach** - Share knowledge with the community
4. **Certify** - Consider Microsoft certifications
5. **Build** - Create and publish your own modules

---

## Contributing

This course is open source. Contributions welcome!

---

*Last Updated: 2026*
*This course is designed to take you from beginner to advanced PowerShell user.*
