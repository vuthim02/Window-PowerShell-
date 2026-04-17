# Module 19: Active Directory Administration

## Learning Objectives
By the end of this module, you will:
- Understand the Active Directory module for PowerShell
- Create, modify, and manage AD users
- Manage AD groups and group membership
- Search AD with advanced filtering
- Perform bulk operations
- Automate AD tasks

## Table of Contents
1. [Introduction to Active Directory Module](#1-introduction-to-active-directory-module)
2. [Connecting to Active Directory](#2-connecting-to-active-directory)
3. [Managing Users](#3-managing-users)
4. [Managing Groups](#4-managing-groups)
5. [Searching Active Directory](#5-searching-active-directory)
6. [Organizational Units](#6-organizational-units)
7. [Bulk Operations](#7-bulk-operations)
8. [Reporting](#8-reporting)
9. [Exercises](#exercises)

---

## 1. Introduction to Active Directory Module

### What is Active Directory PowerShell?

The Active Directory Module provides cmdlets for managing AD DS (Active Directory Domain Services) and AD LDS (Lightweight Directory Services).

### Requirements

| Requirement | Description |
|-------------|-------------|
| Windows OS | Windows 7/8/10/11 or Windows Server |
| RSAT | Remote Server Administration Tools |
| Module | ActiveDirectory module |
| Permissions | Appropriate AD permissions |

### Installing RSAT

```powershell
# Windows 10/11 - Install RSAT
Add-WindowsCapability -Online -Name Rsat.ActiveDirectory.DS-LDS.Tools~~~~0.0.1.0

# Or via Settings
# Settings > Apps > Optional Features > Add a feature > RSAT: Active Directory Domain Services and Lightweight Directory Services Tools
```

### Importing the Module

```powershell
# Import module
Import-Module ActiveDirectory

# Check module loaded
Get-Module ActiveDirectory

# Get all AD cmdlets
Get-Command -Module ActiveDirectory
```

### AD Module Cmdlets Overview

| Category | Cmdlets |
|----------|---------|
| Users | New-ADUser, Get-ADUser, Set-ADUser, Remove-ADUser |
| Groups | New-ADGroup, Get-ADGroup, Add-ADGroupMember |
| Computers | New-ADComputer, Get-ADComputer, Set-ADComputer |
| OUs | New-ADOrganizationalUnit, Get-ADOrganizationalUnit |
| Organizational | Search-ADAccount, Get-ADDomain, Get-ADForest |

---

## 2. Connecting to Active Directory

### Default Domain Connection

```powershell
# Import module
Import-Module ActiveDirectory

# Get current domain
Get-ADDomain

# Get forest information
Get-ADForest

# Get domain controller
Get-ADDomainController -Discover
```

### Connecting to Specific Domain/Server

```powershell
# Connect to specific domain
Get-ADUser -Identity John -Server dc01.contoso.com

# Connect with credential
$cred = Get-Credential
Get-ADUser -Identity John -Server dc01.contoso.com -Credential $cred

# Discover domain controllers
Get-ADDomainController -DomainName contoso.com -Discover
```

### Finding Your Context

```powershell
# Current user context
Get-ADUser $env:USERNAME

# User's domain
(Get-ADUser $env:USERNAME).DistinguishedName

# Domain naming context
(Get-ADDomain).DistinguishedName
```

---

## 3. Managing Users

### Getting Users

```powershell
# Get user by identity (sAMAccountName)
Get-ADUser -Identity JohnDoe

# Get user by Distinguished Name
Get-ADUser -Identity "CN=John Doe,OU=Users,DC=contoso,DC=com"

# Get user by GUID
Get-ADUser -Identity "xxxx-xxxx-xxxx"

# Get user properties
Get-ADUser -Identity JohnDoe -Properties *

# Get specific properties
Get-ADUser -Identity JohnDoe -Properties DisplayName, EmailAddress, Title
```

### User Properties Reference

| Property | Description | Parameter |
|----------|-------------|-----------|
| sAMAccountName | Login name | -Identity |
| GivenName | First name | -GivenName |
| Surname | Last name | -Surname |
| Name | Full name | -Name |
| DisplayName | Display name | -DisplayName |
| UserPrincipalName | UPN (email format) | -UserPrincipalName |
| EmailAddress | Email | -EmailAddress |
| Title | Job title | -Title |
| Department | Department | -Department |
| Manager | Manager DN | -Manager |
| AccountExpirationDate | Account expiry | -AccountExpirationDate |
| Enabled | Account status | -Enabled |

### Creating Users

```powershell
# Basic user creation
New-ADUser -Name "John Doe" `
    -GivenName "John" `
    -Surname "Doe" `
    -SamAccountName "JohnDoe" `
    -UserPrincipalName "JohnDoe@contoso.com" `
    -Path "OU=Users,DC=contoso,DC=com" `
    -AccountPassword (ConvertTo-SecureString "P@ssw0rd123" -AsPlainText -Force) `
    -Enabled $true

# With additional properties
New-ADUser -Name "Jane Smith" `
    -GivenName "Jane" `
    -Surname "Smith" `
    -SamAccountName "JaneSmith" `
    -UserPrincipalName "JaneSmith@contoso.com" `
    -EmailAddress "Jane.Smith@contoso.com" `
    -Title "Software Engineer" `
    -Department "IT" `
    -Company "Contoso" `
    -Path "OU=IT,OU=Users,DC=contoso,DC=com" `
    -AccountPassword (ConvertTo-SecureString "P@ssw0rd123" -AsPlainText -Force) `
    -Enabled $true `
    -ChangePasswordAtLogon $true
```

### Modifying Users

```powershell
# Update single property
Set-ADUser -Identity JohnDoe -Title "Senior Engineer"

# Update multiple properties
Set-ADUser -Identity JohnDoe `
    -Title "Senior Engineer" `
    -Department "Engineering" `
    -Office "Building A" `
    -PhoneNumber "555-1234"

# Update manager
$manager = Get-ADUser -Identity JaneDoe
Set-ADUser -Identity JohnDoe -Manager $manager.DistinguishedName

# Disable account
Disable-ADAccount -Identity JohnDoe

# Enable account
Enable-ADAccount -Identity JohnDoe

# Reset password
Set-ADAccountPassword -Identity JohnDoe -NewPassword (ConvertTo-SecureString "NewP@ss123" -AsPlainText -Force)

# Force password change at next logon
Set-ADUser -Identity JohnDoe -ChangePasswordAtLogon $true
```

### Removing Users

```powershell
# Remove user (moves to AD Recycle Bin if enabled)
Remove-ADUser -Identity JohnDoe -Confirm:$false

# Remove with force
Remove-ADUser -Identity JohnDoe -Force -Confirm:$false
```

### Searching for Users

```powershell
# Search users in OU
Get-ADUser -SearchBase "OU=Users,DC=contoso,DC=com" -Filter *

# Search by name
Get-ADUser -Filter {Name -like "*John*"}

# Search by department
Get-ADUser -Filter {Department -eq "Engineering"}

# Search by property
Get-ADUser -Properties DisplayName, Department -Filter * | 
    Where-Object { $_.Department -eq "Sales" }

# Search disabled accounts
Search-ADAccount -AccountDisabled -UsersOnly

# Search expired accounts
Search-ADAccount -AccountExpired -UsersOnly

# Search locked accounts
Search-ADAccount -LockedOut -UsersOnly
```

---

## 4. Managing Groups

### Getting Groups

```powershell
# Get group by name
Get-ADGroup -Identity "Domain Admins"

# Get group members
Get-ADGroupMember -Identity "Domain Admins"

# Get user's groups
Get-ADPrincipalGroupMembership -Identity JohnDoe

# Nested group members (recursive)
Get-ADGroupMember -Identity "Enterprise Admins" -Recursive
```

### Group Properties

| Property | Description |
|----------|-------------|
| Name | Group display name |
| SamAccountName | Login name |
| GroupCategory | Security or Distribution |
| GroupScope | DomainLocal, Global, Universal |
| Description | Group description |
| Members | Group members |

### Creating Groups

```powershell
# Create security group
New-ADGroup -Name "Project Team" `
    -SamAccountName "ProjectTeam" `
    -GroupCategory Security `
    -GroupScope Global `
    -Path "OU=Groups,DC=contoso,DC=com" `
    -Description "Project Team members"

# Create distribution group
New-ADGroup -Name "Email List" `
    -SamAccountName "EmailList" `
    -GroupCategory Distribution `
    -GroupScope Universal `
    -Path "OU=Groups,DC=contoso,DC=com"

# Create with members
New-ADGroup -Name "IT Admins" `
    -SamAccountName "ITAdmins" `
    -GroupCategory Security `
    -GroupScope Global `
    -Path "OU=Groups,DC=contoso,DC=com" `
    -Members "JohnDoe", "JaneDoe"
```

### Managing Group Membership

```powershell
# Add member to group
Add-ADGroupMember -Identity "ProjectTeam" -Members JohnDoe

# Add multiple members
Add-ADGroupMember -Identity "ProjectTeam" -Members JohnDoe, JaneDoe, BobSmith

# Add from pipeline
Get-ADUser -Filter {Department -eq "Sales"} | 
    Add-ADGroupMember -Identity "SalesTeam"

# Remove member from group
Remove-ADGroupMember -Identity "ProjectTeam" -Members JohnDoe -Confirm:$false

# Remove all members
Get-ADGroupMember -Identity "ProjectTeam" | 
    Remove-ADGroupMember -Identity "ProjectTeam" -Confirm:$false

# Replace group members
Set-ADGroup -Identity "ProjectTeam" -Replace @{member=@("JohnDoe","JaneDoe")}
```

### Group Operations

```powershell
# Rename group
Rename-ADObject -Identity "CN=ProjectTeam,OU=Groups,DC=contoso,DC=com" -NewName "NewProjectTeam"

# Move group
Move-ADObject -Identity "CN=ProjectTeam,OU=Groups,DC=contoso,DC=com" -TargetPath "OU=IT,OU=Groups,DC=contoso,DC=com"

# Set group description
Set-ADGroup -Identity "ProjectTeam" -Description "Project Alpha Team"

# Remove group
Remove-ADGroup -Identity "ProjectTeam" -Confirm:$false
```

### Group Reporting

```powershell
# List all groups
Get-ADGroup -Filter *

# Groups by type
Get-ADGroup -Filter {GroupCategory -eq "Security"}
Get-ADGroup -Filter {GroupScope -eq "Global"}

# Empty groups
Get-ADGroup -Filter * -Properties Members | 
    Where-Object { $_.Members.Count -eq 0 }

# Large groups
Get-ADGroup -Filter * -Properties Members | 
    Sort-Object Members.Count -Descending | 
    Select-Object Name, @{N='MemberCount';E={$_.Members.Count}} -First 10
```

---

## 5. Searching Active Directory

### Advanced Filtering

```powershell
# Filter syntax examples
Get-ADUser -Filter {Department -eq "IT" -and Title -like "*Manager*"}

Get-ADUser -Filter {Enabled -eq $true -and PasswordExpired -eq $false}

Get-ADUser -Filter {WhenCreated -ge "2024-01-01"}

# Complex filters
Get-ADUser -Filter {
    (City -eq "Seattle" -or City -eq "Portland") -and 
    Department -ne "Temp" -and 
    Enabled -eq $true
}
```

### LDAP Filters

```powershell
# LDAP filter syntax
Get-ADUser -LDAPFilter "(title=Manager)"

Get-ADUser -LDAPFilter "(&(objectClass=user)(department=IT))"

Get-ADUser -LDAPFilter "(&(objectCategory=person)(objectClass=user)(!accountLockoutTime=*))"

Get-ADUser -LDAPFilter "(manager=CN=John Doe,OU=Users,DC=contoso,DC=com)"
```

### Search Parameters

```powershell
# Search base
Get-ADUser -SearchBase "OU=IT,OU=Users,DC=contoso,DC=com" -Filter *

# Search scope
# Base: 0 - Only search base
# OneLevel: 1 - Base + immediate children
# Subtree: 2 - Base + all descendants (default)

Get-ADUser -SearchBase "DC=contoso,DC=com" -SearchScope Subtree -Filter {Department -eq "IT"}

# Result size limit
Get-ADUser -ResultSetSize 100 -Filter *
```

### Finding Objects

```powershell
# Find computers
Get-ADComputer -Filter {OperatingSystem -like "*Windows Server*"} | 
    Select-Object Name, OperatingSystem

# Find OUs
Get-ADOrganizationalUnit -Filter {Name -like "*IT*"}

# Find all objects in OU
Get-ADObject -SearchBase "OU=Users,DC=contoso,DC=com" -Filter *
```

---

## 6. Organizational Units

### Getting OUs

```powershell
# List OUs
Get-ADOrganizationalUnit -Filter *

# Get OU by DN
Get-ADOrganizationalUnit -Identity "OU=IT,OU=Users,DC=contoso,DC=com"

# Get OU details
Get-ADOrganizationalUnit -Identity "OU=IT,OU=Users,DC=contoso,DC=com" -Properties *
```

### Creating OUs

```powershell
# Create basic OU
New-ADOrganizationalUnit -Name "IT" -Path "DC=contoso,DC=com"

# Create nested OU
New-ADOrganizationalUnit -Name "Developers" -Path "OU=IT,DC=contoso,DC=com"

# Create with protection
New-ADOrganizationalUnit -Name "Sensitive" `
    -Path "DC=contoso,DC=com" `
    -ProtectedFromAccidentalDeletion $true

# Create OU hierarchy
$ouPath = "DC=contoso,DC=com"
$ous = @("Departments", "Departments/IT", "Departments/Sales", "Departments/HR")
foreach ($ou in $ous) {
    New-ADOrganizationalUnit -Name $ou.Split("/")[-1] -Path $ouPath -Force
    $ouPath = "OU=$($ou.Split("/")[-1]),DC=contoso,DC=com"
}
```

### OU Operations

```powershell
# Move objects to OU
Move-ADObject -Identity "CN=JohnDoe,OU=Users,DC=contoso,DC=com" `
    -TargetPath "OU=IT,OU=Users,DC=contoso,DC=com"

# Get all users in OU
Get-ADUser -SearchBase "OU=IT,OU=Users,DC=contoso,DC=com" -Filter *

# Get all computers in OU
Get-ADComputer -SearchBase "OU=Computers,DC=contoso,DC=com" -Filter *

# Enable protection
Set-ADOrganizationalUnit -Identity "OU=IT,DC=contoso,DC=com" `
    -ProtectedFromAccidentalDeletion $true

# Disable protection
Set-ADOrganizationalUnit -Identity "OU=IT,DC=contoso,DC=com" `
    -ProtectedFromAccidentalDeletion $false
```

### OU Structure Script

```powershell
function Get-ADOUHierarchy {
    param(
        [string]$SearchBase = (Get-ADDomain).DistinguishedName,
        [int]$Depth = 0
    )
    
    $ous = Get-ADOrganizationalUnit -SearchBase $SearchBase -SearchScope OneLevel -Filter *
    
    foreach ($ou in $ous) {
        $indent = "  " * $Depth + $ou.Name
        Write-Host $indent
        
        Get-ADOUHierarchy -SearchBase $ou.DistinguishedName -Depth ($Depth + 1)
    }
}
```

---

## 7. Bulk Operations

### Bulk User Creation

```powershell
# From CSV
$users = Import-Csv -Path C:\Users.csv

foreach ($user in $users) {
    try {
        New-ADUser -Name $user.Name `
            -GivenName $user.FirstName `
            -Surname $user.LastName `
            -SamAccountName $user.SamAccountName `
            -UserPrincipalName "$($user.SamAccountName)@contoso.com" `
            -Department $user.Department `
            -Path $user.OU `
            -AccountPassword (ConvertTo-SecureString $user.Password -AsPlainText -Force) `
            -Enabled $true `
            -ErrorAction Stop
        
        Write-Host "Created: $($user.SamAccountName)" -ForegroundColor Green
    }
    catch {
        Write-Host "Failed: $($user.SamAccountName) - $_" -ForegroundColor Red
    }
}
```

### CSV Template

```csv
Name,FirstName,LastName,SamAccountName,Department,OU,Password
John Doe,John,Doe,JohnDoe,IT,"OU=IT,DC=contoso,DC=com",P@ssw0rd123!
Jane Smith,Jane,Smith,JaneSmith,Sales,"OU=Sales,DC=contoso,DC=com",P@ssw0rd123!
```

### Bulk Group Management

```powershell
# Add multiple users to multiple groups
$groups = @("ProjectAlpha", "ProjectBeta", "ProjectGamma")
$users = Get-ADUser -Filter {Department -eq "Engineering"}

foreach ($user in $users) {
    foreach ($group in $groups) {
        try {
            Add-ADGroupMember -Identity $group -Members $user.SamAccountName -ErrorAction Stop
            Write-Host "Added $($user.SamAccountName) to $group"
        }
        catch {
            Write-Host "Failed to add $($user.SamAccountName) to $group" -ForegroundColor Red
        }
    }
}
```

### Bulk Password Reset

```powershell
# Reset password for users in OU
Get-ADUser -SearchBase "OU=TempUsers,DC=contoso,DC=com" -Filter * |
    Set-ADAccountPassword -NewPassword (ConvertTo-SecureString "TempP@ss123" -AsPlainText -Force) `
    -Reset

# Force password change at logon
Get-ADUser -SearchBase "OU=NewHires,DC=contoso,DC=com" -Filter * |
    Set-ADUser -ChangePasswordAtLogon $true
```

### Bulk Account Operations

```powershell
# Disable accounts
Get-ADUser -Filter {LastLogonDate -lt (Get-Date).AddDays(-90)} |
    Disable-ADAccount

# Enable accounts
Get-ADUser -Filter {AccountLockOutTime -ne $null} |
    Unlock-ADAccount

# Update attributes
Get-ADUser -Filter {Title -eq "VP"} |
    Set-ADUser -Replace @{Description="Vice President"}
```

---

## 8. Reporting

### User Reports

```powershell
# All enabled users
Get-ADUser -Filter {Enabled -eq $true} |
    Select-Object Name, SamAccountName, Department, EmailAddress |
    Export-Csv -Path C:\Reports\EnabledUsers.csv -NoTypeInformation

# Users by department
Get-ADUser -Filter * -Properties Department |
    Group-Object Department |
    Select-Object Name, Count |
    Sort-Object Count -Descending

# Password expiration report
Get-ADUser -Filter * -Properties PasswordLastSet, PasswordNeverExpires |
    Where-Object { -not $_.PasswordNeverExpires } |
    Select-Object Name, PasswordLastSet, @{N='DaysUntilExpiry';E={
        $days = (($_.PasswordLastSet.AddDays(90) - (Get-Date)).Days)
        $days
    }} |
    Sort-Object DaysUntilExpiry
```

### Group Reports

```powershell
# All group memberships
Get-ADGroup -Filter * |
    ForEach-Object {
        $group = $_
        Get-ADGroupMember -Identity $group.SamAccountName -Recursive |
            Select-Object @{N='Group';E={$group.Name}}, SamAccountName, objectClass
    } |
    Export-Csv -Path C:\Reports\AllGroupMemberships.csv -NoTypeInformation

# Group ownership
Get-ADGroup -Filter * -Properties ManagedBy |
    Select-Object Name, @{N='Owner';E={
        if ($_.ManagedBy) {
            (Get-ADUser -Identity $_.ManagedBy -ErrorAction SilentlyContinue).Name
        }
    }}
```

### Account Status Reports

```powershell
# Disabled accounts
Get-ADUser -Filter {Enabled -eq $false} |
    Select-Object Name, SamAccountName, whenChanged |
    Sort-Object whenChanged -Descending

# Locked accounts
Search-ADAccount -LockedOut -UsersOnly |
    Select-Object Name, SamAccountName, LockedOut, LastLogonDate

# Expired accounts
Search-ADAccount -AccountExpired -UsersOnly |
    Select-Object Name, AccountExpirationDate

# Password never expires
Get-ADUser -Filter {PasswordNeverExpires -eq $true} -Properties PasswordNeverExpires |
    Select-Object Name, SamAccountName |
    Export-Csv -Path C:\Reports\NoPasswordExpiry.csv -NoTypeInformation
```

### Activity Reports

```powershell
# Never logged in
Get-ADUser -Filter * -Properties LastLogonDate |
    Where-Object { $_.LastLogonDate -eq $null } |
    Select-Object Name, whenCreated

# Not logged in for 90 days
$inactiveDate = (Get-Date).AddDays(-90)
Get-ADUser -Filter {LastLogonDate -lt $inactiveDate} -Properties LastLogonDate |
    Select-Object Name, SamAccountName, LastLogonDate, Department

# New accounts this month
$monthStart = Get-Date -Day 1 -Hour 0 -Minute 0 -Second 0
Get-ADUser -Filter {WhenCreated -ge $monthStart} -Properties WhenCreated |
    Select-Object Name, WhenCreated, Department
```

---

## Module Summary

### Key Takeaways

1. **AD Module** provides comprehensive AD management
2. **User management** includes creation, modification, and removal
3. **Group management** covers membership and permissions
4. **LDAP filters** enable powerful searches
5. **Bulk operations** automate repetitive tasks
6. **Reporting** helps monitor AD health

### Key Cmdlets Reference

| Category | Cmdlets |
|----------|---------|
| Users | `Get-ADUser`, `New-ADUser`, `Set-ADUser`, `Remove-ADUser` |
| Groups | `Get-ADGroup`, `New-ADGroup`, `Add-ADGroupMember`, `Get-ADGroupMember` |
| Search | `Get-ADUser -Filter`, `-LDAPFilter`, `-SearchBase` |
| Account | `Enable-ADAccount`, `Disable-ADAccount`, `Unlock-ADAccount` |
| Password | `Set-ADAccountPassword`, `Reset-ADPassword` |
| OUs | `Get-ADOrganizationalUnit`, `New-ADOrganizationalUnit` |

---

## Exercises

### Exercise 1: Basic User Operations
```powershell
# 1. Import ActiveDirectory module
# 2. Get your current user info
# 3. List all users in your domain (if available)
# 4. Find your domain info
```

### Exercise 2: User Creation Script
```powershell
# Create a script that:
# 1. Takes user details as parameters
# 2. Creates user with all properties
# 3. Adds to specified group
# 4. Reports success/failure
```

### Exercise 3: Group Membership Report
```powershell
# Create report script:
# 1. Gets all members of specified group
# 2. Shows nested membership
# 3. Exports to CSV
```

### Exercise 4: Bulk User Operations
```powershell
# Create from CSV:
# 1. Design CSV template
# 2. Create users from CSV
# 3. Handle errors gracefully
# 4. Log all operations
```

### Exercise 5: AD Reporting Script
```powershell
# Create comprehensive report:
# 1. All enabled/disabled users
# 2. Password expiration status
# 3. Group membership summary
# 4. Account lockout status
```

---

## Additional Resources

### Official Documentation
- [Active Directory PowerShell](https://learn.microsoft.com/en-us/powershell/module/activedirectory/)
- [AD DS Cmdlets](https://learn.microsoft.com/en-us/powershell/module/addsadministration/)

### Video Reference
- [PowerShell and Active Directory Essentials](https://youtu.be/-zDXTLiX_wk)

### Previous Module
[Module 18: User Management and Security](../18-user-security/README.md)

### Next Module
[Module 20: Desired State Configuration (DSC)](../20-dsc/README.md)
