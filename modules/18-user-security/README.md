# Module 18: User Management and Security

## Learning Objectives
- Manage local users and groups
- Work with ACLs
- Secure credentials
- Implement security best practices

## Table of Contents
1. [Local User Management](#1-local-user-management)
2. [Working with ACLs](#2-working-with-acls)
3. [Credential Management](#3-credential-management)

---

## 1. Local User Management

### User Cmdlets (Requires Admin)

```powershell
# Get local users
Get-LocalUser

# Create user
New-LocalUser -Name "TestUser" -Password (ConvertTo-SecureString "P@ssword1" -AsPlainText -Force)

# Set password
Set-LocalUser -Name "TestUser" -Password (ConvertTo-SecureString "NewP@ss" -AsPlainText -Force)

# Add to group
Add-LocalGroupMember -Group "Administrators" -Member "TestUser"

# Remove user
Remove-LocalUser -Name "TestUser"
```

### Group Management

```powershell
# Get local groups
Get-LocalGroup

# Get group members
Get-LocalGroupMember -Group "Administrators"

# Create group
New-LocalGroup -Name "PowerUsers" -Description "Power users group"

# Add member
Add-LocalGroupMember -Group "PowerUsers" -Member "TestUser"
```

---

## 2. Working with ACLs

### Get ACL

```powershell
# Get file ACL
Get-Acl C:\folder

# Get ACL for registry
Get-Acl HKLM:\SOFTWARE\MyApp

# Display ACL
(Get-Acl C:\folder).Access
```

### Set ACL

```powershell
# Get current ACL
$acl = Get-Acl C:\folder

# Create rule
$rule = New-Object System.Security.AccessControl.FileSystemAccessRule(
    "Domain\User", "FullControl", "Allow"
)

# Apply rule
$acl.SetAccessRule($rule)
Set-Acl -Path C:\folder -AclObject $acl
```

---

## 3. Credential Management

### Secure Passwords

```powershell
# Convert to secure string
$secure = ConvertTo-SecureString "P@ssword" -AsPlainText -Force

# Convert from secure string
$bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
$plain = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr)

# Create credential
$cred = New-Object System.Management.Automation.PSCredential("user", $secure)
```

### Credential File

```powershell
# Save credential
$cred | Export-Clixml C:\cred.xml

# Load credential
$cred = Import-Clixml C:\cred.xml

# Use credential
Invoke-Command -ComputerName Server01 -Credential $cred -ScriptBlock { Get-Process }
```

---

## Exercises

### Exercise 1: User Management
```powershell
# 1. List all local users
# 2. Create a test user
# 3. Add to Administrators
# 4. Remove test user
```

### Exercise 2: ACL Operations
```powershell
# 1. Get ACL of a folder
# 2. Display permissions
# 3. Modify permissions
```

---

## Previous Module
[Module 17: Working with the Registry](../17-registry/README.md)

### Next Module
[Module 19: Active Directory Administration](../19-active-directory/README.md)
