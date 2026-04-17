<#
.SYNOPSIS
    Project 4: User Report

.DESCRIPTION
    Generates a report of local or domain user accounts.
    
.FEATURES
    - List local users (Windows)
    - List AD users if module available
    - Filter by enabled/disabled
    - Export to CSV

#>
param(
    [switch]$Active,
    [switch]$Local,
    [string]$ExportPath
)

$report = @()

Write-Host "Generating User Report..." -ForegroundColor Cyan

if ($Local -or -not (Get-Module -ListAvailable ActiveDirectory)) {
    Write-Host "Getting local users..." -ForegroundColor Gray
    
    $adsi = [System.Security.Principal.NTAccount]::new('BUILTIN\Administrators')
    
    $report += [PSCustomObject]@{
        Name = $env:USERNAME
        Type = 'Current'
        Enabled = $true
        Description = "Currently logged in user"
    }
} else {
    Import-Module ActiveDirectory -ErrorAction SilentlyContinue
    
    $filter = if ($Active) { { Enabled -eq $true } } else { * }
    $users = Get-ADUser -Filter $filter -Properties DisplayName, Email, LastLogon, Created, Department, Title -ErrorAction SilentlyContinue
    
    foreach ($user in $users) {
        $report += [PSCustomObject]@{
            Name = $user.DisplayName
            Username = $user.SamAccountName
            Email = $user.EmailAddress
            Enabled = $user.Enabled
            LastLogon = $user.LastLogonDate
            Created = $user.Created
            Department = $user.Department
            Title = $user.Title
        }
    }
}

Write-Host "`n--- User Report ---" -ForegroundColor Yellow
$report | Format-Table -AutoSize

if ($ExportPath) {
    $report | Export-Csv -Path $ExportPath -NoTypeInformation
    Write-Host "`nExported to: $ExportPath" -ForegroundColor Green
}