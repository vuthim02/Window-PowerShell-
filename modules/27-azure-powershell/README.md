# Module 27: Azure PowerShell

## Learning Objectives
By the end of this module, you will:
- Install and configure Azure PowerShell
- Connect to Azure
- Manage Azure resources
- Work with Azure AD
- Automate Azure tasks
- Use Azure CLI in PowerShell

## Table of Contents
1. [Getting Started](#1-getting-started)
2. [Azure Authentication](#2-azure-authentication)
3. [Managing Azure AD](#3-managing-azure-ad)
4. [Azure Compute](#4-azure-compute)
5. [Azure Storage](#5-azure-storage)
6. [Azure Networking](#6-azure-networking)
7. [Azure Automation](#7-azure-automation)
8. [Exercises](#exercises)

---

## 1. Getting Started

### Installing Azure PowerShell

```powershell
# Check if Az module is installed
Get-Module -ListAvailable Az*

# Install Az module (PowerShell 5.1+)
Install-Module -Name Az -AllowClobber -Scope CurrentUser

# Install for all users (requires admin)
Install-Module -Name Az -AllowClobber -Scope AllUsers

# Update module
Update-Module -Name Az
```

### AzureRM vs Az

| Module | Status | Recommendation |
|--------|--------|----------------|
| AzureRM | Deprecated | Use Az |
| Az | Current | Use for new projects |

### Az Module Overview

```powershell
# List all Az modules
Get-Module Az* -ListAvailable

# List cmdlets in module
Get-Command -Module Az.Compute

# Common Az modules
Az.Compute     # VMs
Az.Storage      # Storage accounts
Az.Network      # Virtual networks
Az.Resources    # Resource groups
Az.Account     # Authentication
Az.ActiveDirectory  # Azure AD
Az.Automation   # Automation accounts
Az.KeyVault     # Key Vault
Az.Sql          # Azure SQL
```

### Connecting to Azure

```powershell
# Connect to Azure
Connect-AzAccount

# Connect to specific tenant
Connect-AzAccount -TenantId "your-tenant-id"

# Connect with subscription
Connect-AzAccount -Subscription "subscription-id"

# Disconnect
Disconnect-AzAccount
```

---

## 2. Azure Authentication

### Interactive Login

```powershell
# Basic login
Connect-AzAccount

# Login with tenant
Connect-AzAccount -TenantId "tenant-id"

# Login with subscription
Connect-AzAccount -Subscription "subscription-id"
```

### Service Principal

```powershell
# Create service principal in Azure AD
$sp = New-AzADServicePrincipal -DisplayName "PowerShell-SP" -Role Contributor

# Get credentials
$cert = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2
$cert.Import("path-to-certificate")
$credential = New-AzADSpCredential -ServicePrincipalId $sp.AppId

# Login with service principal
Connect-AzAccount -ServicePrincipal `
    -ApplicationId $sp.AppId `
    -Tenant $tenantId `
    -CertificateThumbprint $cert.Thumbprint
```

### Credential File

```powershell
# Save context
Save-AzContext -Path "C:\az-context.json"

# Load context
Import-AzContext -Path "C:\az-context.json"
```

### Multiple Accounts

```powershell
# List accounts
Get-AzContext -ListAvailable

# Set context
Set-AzContext -Subscription "subscription-id"

# Set context by name
Set-AzContext -Name "Production"
```

---

## 3. Managing Azure AD

### Azure AD Module

```powershell
# Install Azure AD module (if needed)
Install-Module AzureAD

# Connect
Connect-AzureAD

# Get tenant info
Get-AzureADTenantDetail
```

### User Management

```powershell
# Get users
Get-AzureADUser

# Get user by UPN
Get-AzureADUser -ObjectId "user@domain.com"

# Create user
$password = ConvertTo-SecureString "P@ssw0rd!" -AsPlainText -Force
New-AzureADUser -DisplayName "John Doe" `
    -PasswordProfile $password `
    -UserPrincipalName "johnd@domain.com" `
    -MailNickName "johnd" `
    -AccountEnabled $true

# Update user
Set-AzureADUser -ObjectId "user@domain.com" `
    -DisplayName "John D. Doe"

# Delete user
Remove-AzureADUser -ObjectId "user@domain.com"
```

### Group Management

```powershell
# Get groups
Get-AzureADGroup

# Create group
New-AzureADGroup -DisplayName "IT Team" `
    -MailEnabled $false `
    -SecurityEnabled $true `
    -MailNickName "ITTeam"

# Add member
Add-AzureADGroupMember -ObjectId "group-id" `
    -RefObjectId "user-id"

# Get members
Get-AzureADGroupMember -ObjectId "group-id"
```

---

## 4. Azure Compute

### Resource Groups

```powershell
# Create resource group
New-AzResourceGroup -Name "MyResourceGroup" -Location "eastus"

# List resource groups
Get-AzResourceGroup

# Get resource group
Get-AzResourceGroup -Name "MyResourceGroup"

# Delete resource group
Remove-AzResourceGroup -Name "MyResourceGroup" -Force
```

### Virtual Machines

```powershell
# Create VM configuration
$vmConfig = New-AzVMConfig `
    -VMName "MyVM" `
    -VMSize "Standard_DS2_v2"

# Set credentials
$credential = Get-Credential

# Set OS settings
$vmConfig = Set-AzVMOperatingSystem `
    -VM $vmConfig `
    -Windows `
    -ComputerName "MyVM" `
    -Credential $credential `
    -ProvisionVMAgent `
    -EnableAutoUpdate

# Set image
$vmConfig = Set-AzVMSourceImage `
    -VM $vmConfig `
    -PublisherName "MicrosoftWindowsServer" `
    -Offer "WindowsServer" `
    -Skus "2019-Datacenter" `
    -Version "latest"

# Create network interface
$pip = New-AzPublicIpAddress `
    -ResourceGroupName "MyResourceGroup" `
    -Location "eastus" `
    -Name "MyPublicIP" `
    -AllocationMethod Dynamic

$nic = New-AzNetworkInterface `
    -ResourceGroupName "MyResourceGroup" `
    -Location "eastus" `
    -Name "MyNIC" `
    -PublicIpAddressId $pip.Id `
    -SubnetId $subnet.Id

$vmConfig = Add-AzVMNetworkInterface `
    -VM $vmConfig `
    -Id $nic.Id

# Create VM
New-AzVM `
    -ResourceGroupName "MyResourceGroup" `
    -Location "eastus" `
    -VM $vmConfig
```

### VM Operations

```powershell
# Start VM
Start-AzVM -ResourceGroupName "MyResourceGroup" -Name "MyVM"

# Stop VM
Stop-AzVM -ResourceGroupName "MyResourceGroup" -Name "MyVM" -Force

# Restart VM
Restart-AzVM -ResourceGroupName "MyResourceGroup" -Name "MyVM"

# Get VM status
Get-AzVM -ResourceGroupName "MyResourceGroup" -Name "MyVM" -Status

# Get VM sizes
Get-AzVMSize -Location "eastus"
```

---

## 5. Azure Storage

### Storage Accounts

```powershell
# Create storage account
New-AzStorageAccount `
    -ResourceGroupName "MyResourceGroup" `
    -Name "mystorageaccount" `
    -Location "eastus" `
    -SkuName "Standard_LRS" `
    -Kind StorageV2

# Get storage account
Get-AzStorageAccount `
    -ResourceGroupName "MyResourceGroup" `
    -Name "mystorageaccount"

# Get storage keys
Get-AzStorageAccountKey `
    -ResourceGroupName "MyResourceGroup" `
    -Name "mystorageaccount"

# Create storage context
$storageKey = (Get-AzStorageAccountKey `
    -ResourceGroupName "MyResourceGroup" `
    -Name "mystorageaccount")[0].Value

$context = New-AzStorageContext `
    -StorageAccountName "mystorageaccount" `
    -StorageAccountKey $storageKey
```

### Blob Storage

```powershell
# Create container
New-AzStorageContainer `
    -Name "mycontainer" `
    -Permission Blob `
    -Context $context

# Upload blob
Set-AzStorageBlobContent `
    -Container "mycontainer" `
    -File "C:\data\file.txt" `
    -Blob "file.txt" `
    -Context $context

# List blobs
Get-AzStorageBlob `
    -Container "mycontainer" `
    -Context $context

# Download blob
Get-AzStorageBlobContent `
    -Container "mycontainer" `
    -Blob "file.txt" `
    -Destination "C:\downloads\" `
    -Context $context

# Remove blob
Remove-AzStorageBlob `
    -Container "mycontainer" `
    -Blob "file.txt" `
    -Context $context
```

---

## 6. Azure Networking

### Virtual Networks

```powershell
# Create virtual network
New-AzVirtualNetwork `
    -ResourceGroupName "MyResourceGroup" `
    -Name "MyVNet" `
    -AddressPrefix "10.0.0.0/16" `
    -Location "eastus"

# Get virtual network
$vnet = Get-AzVirtualNetwork `
    -ResourceGroupName "MyResourceGroup" `
    -Name "MyVNet"

# Create subnet
$subnetConfig = Add-AzVirtualNetworkSubnetConfig `
    -Name "default" `
    -AddressPrefix "10.0.0.0/24" `
    -VirtualNetwork $vnet

# Save subnet
$vnet | Set-AzVirtualNetwork
```

### Network Security Groups

```powershell
# Create NSG
$nsg = New-AzNetworkSecurityGroup `
    -ResourceGroupName "MyResourceGroup" `
    -Location "eastus" `
    -Name "MyNSG"

# Add rule
$nsgRule = Add-AzNetworkSecurityRuleConfig `
    -Name "AllowHTTP" `
    -Protocol Tcp `
    -Direction Inbound `
    -Priority 100 `
    -SourceAddressPrefix Internet `
    -SourcePortRange * `
    -DestinationAddressPrefix * `
    -DestinationPortRange 80 `
    -Access Allow `
    -NetworkSecurityGroup $nsg

# Save NSG
Set-AzNetworkSecurityGroup -NetworkSecurityGroup $nsg

# Associate NSG with subnet
$vnet = Get-AzVirtualNetwork -ResourceGroupName "MyResourceGroup" -Name "MyVNet"
Set-AzVirtualNetworkSubnetConfig `
    -Name "default" `
    -VirtualNetwork $vnet `
    -NetworkSecurityGroupId $nsg.Id `
    -AddressPrefix "10.0.0.0/24" | Set-AzVirtualNetwork
```

---

## 7. Azure Automation

### Automation Account

```powershell
# Create automation account
New-AzAutomationAccount `
    -ResourceGroupName "MyResourceGroup" `
    -Name "MyAutomationAccount" `
    -Location "eastus" `
    -Plan Basic

# Import module
Import-AzAutomationModule `
    -ResourceGroupName "MyResourceGroup" `
    -AutomationAccountName "MyAutomationAccount" `
    -Name "AzureAD" `
    -SourceLink "https://www.powershellgallery.com/api/v2/package/AzureAD/1.0"

# Create runbook
New-AzAutomationRunbook `
    -ResourceGroupName "MyResourceGroup" `
    -AutomationAccountName "MyAutomationAccount" `
    -Name "StartVMs" `
    -Type PowerShell `
    -Description "Starts all VMs in resource group"
```

### Hybrid Worker

```powershell
# Register hybrid worker
New-AzAutomationHybridWorkerGroup `
    -ResourceGroupName "MyResourceGroup" `
    -AutomationAccountName "MyAutomationAccount" `
    -Name "HybridWorkerGroup" `
    -HybridRunbookWorkerType User `
    -VmId (Get-AzVM -ResourceGroupName "MyResourceGroup")[0].Id
```

---

## Module Summary

### Key Takeaways

1. **Az module** is the current Azure PowerShell module
2. **Connect-AzAccount** authenticates to Azure
3. **Resource groups** organize Azure resources
4. **VMs** can be managed with PowerShell
5. **Automation** enables scheduled tasks

### Key Cmdlets

| Category | Cmdlets |
|----------|---------|
| Auth | `Connect-AzAccount`, `Get-AzContext` |
| Compute | `New-AzVM`, `Start-AzVM`, `Stop-AzVM` |
| Storage | `New-AzStorageAccount`, `Get-AzStorageBlob` |
| Network | `New-AzVirtualNetwork`, `New-AzNetworkSecurityGroup` |
| Automation | `New-AzAutomationAccount`, `New-AzAutomationRunbook` |

---

## Exercises

### Exercise 1: Connect to Azure
```powershell
# 1. Install Az module
# 2. Connect to Azure
# 3. List subscriptions
# 4. Set context
```

### Exercise 2: Resource Management
```powershell
# 1. Create resource group
# 2. List resource groups
# 3. Create storage account
# 4. Delete resource group
```

### Exercise 3: VM Management
```powershell
# 1. Create VM
# 2. Start/stop VM
# 3. Get VM status
# 4. Delete VM
```

### Exercise 4: Automation
```powershell
# 1. Create automation account
# 2. Create runbook
# 3. Test runbook
```

---

## Additional Resources

### Official Documentation
- [Azure PowerShell Overview](https://docs.microsoft.com/en-us/powershell/azure/)
- [Az Module Cmdlets](https://docs.microsoft.com/en-us/powershell/module/az/)

### Previous Module
[Module 26: Terminal Customization](../26-terminal-customization/README.md)

### Next Module
[Module 28: CI/CD and DevOps](../28-cicd/README.md)
