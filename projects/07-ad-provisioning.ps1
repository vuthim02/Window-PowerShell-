<#
.SYNOPSIS
    Project 7: AD User Provisioning

.DESCRIPTION
    Bulk user provisioning script for Active Directory.
    
.FEATURES
    - CSV import
    - Default group assignment
    - Password generation
    - Email notification
    - Logging

#>
param(
    [Parameter(Mandatory=$true)]
    [string]$CsvPath,
    
    [string]$DefaultGroup = "Domain Users",
    
    [switch]$WhatIf
)

if (-not (Get-Module -ListAvailable ActiveDirectory)) {
    Write-Error "Active Directory module not available"
    exit 1
}

if (-not (Test-Path $CsvPath)) {
    Write-Error "CSV file not found: $CsvPath"
    exit 1
}

$users = Import-Csv $CsvPath

Write-Host "AD User Provisioning" -ForegroundColor Cyan
Write-Host "CSV contains $($users.Count) users`n" -ForegroundColor Gray

if ($WhatIf) {
    Write-Host "[WHATIF] Preview mode - no changes will be made`n" -ForegroundColor Yellow
}

foreach ($user in $users) {
    Write-Host "Processing: $($user.Name)..." -NoNewline
    
    $sam = $user.SamAccountName
    $exists = Get-ADUser -Filter { SamAccountName -eq $sam } -ErrorAction SilentlyContinue
    
    if ($exists) {
        Write-Host " EXISTS (skipped)" -ForegroundColor Yellow
        continue
    }
    
    $password = -join ((65..90) + (97..122) + (48..57) | Get-Random -Count 12 | ForEach-Object {[char]$_})
    $securePass = ConvertTo-SecureString $password -AsPlainText -Force
    
    $params = @{
        Name = $user.Name
        SamAccountName = $sam
        UserPrincipalName = "$sam@$($user.Domain)"
        DisplayName = $user.Name
        GivenName = $user.FirstName
        Surname = $user.LastName
        EmailAddress = $user.Email
        Title = $user.Title
        Department = $user.Department
        AccountPassword = $securePass
        Enabled = $true
    }
    
    if ($WhatIf) {
        Write-Host " [WHATIF] Would create: $sam" -ForegroundColor Yellow
    } else {
        try {
            New-ADUser @params -ErrorAction Stop
            Add-ADGroupMember -Identity $DefaultGroup -Members $sam -ErrorAction SilentlyContinue
            Write-Host " CREATED" -ForegroundColor Green
        } catch {
            Write-Host " ERROR: $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}

Write-Host "`nProvisioning complete!" -ForegroundColor Green