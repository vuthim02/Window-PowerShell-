<#
.SYNOPSIS
    Generate user report

.DESCRIPTION
    Creates a user account report
#>
param(
    [switch]$Active,
    [switch]$Export
)

$report = @()

if (Get-Module -ListAvailable ActiveDirectory) {
    Import-Module ActiveDirectory -ErrorAction SilentlyContinue
    
    $users = if ($Active) {
        Get-ADUser -Filter { Enabled -eq $true } -Properties *
    } else {
        Get-ADUser -Filter * -Properties *
    }
    
    foreach ($user in $users) {
        $report += [PSCustomObject]@{
            Name = $user.Name
            Username = $user.SamAccountName
            Email = $user.EmailAddress
            Enabled = $user.Enabled
            LastLogon = $user.LastLogonDate
            Created = $user.Created
            Department = $user.Department
            Title = $user.Title
        }
    }
} else {
    $currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $report += [PSCustomObject]@{
        Name = $currentUser.Name
        Username = $currentUser.Name
        AuthType = $currentUser.AuthenticationType
    }
}

if ($Export) {
    $path = "$env:TEMP\user_report_$(Get-Date -Format 'yyyyMMddHHmmss').csv"
    $report | Export-Csv -Path $path -NoTypeInformation
    Write-Host "Exported to: $path"
} else {
    $report | Format-Table -AutoSize
}