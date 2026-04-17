<#
.SYNOPSIS
    Project 11: Security Audit

.DESCRIPTION
    Comprehensive security audit of the system.
    
.FEATURES
    - User account audit
    - Service audit
    - Open port scan
    - Security policy check
    - Windows Firewall status
    - Audit log review

#>
param(
    [string]$ExportPath,
    [switch]$Detailed
)

$audit = @()

Write-Host "=== Security Audit Report ===" -ForegroundColor Cyan
Write-Host "Generated: $(Get-Date)`n" -ForegroundColor Gray

Write-Host "--- User Accounts ---" -ForegroundColor Yellow
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$principal = [Security.Principal.WindowsPrincipal]$currentUser
$isAdmin = $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

$audit += [PSCustomObject]@{
    Category = "User Accounts"
    Item = "Current User"
    Status = $currentUser.Name
    Risk = if ($isAdmin) { "HIGH - Running as Admin" } else { "Normal" }
}

$audit += [PSCustomObject]@{
    Category = "User Accounts"
    Item = "Is Admin"
    Status = $isAdmin
    Risk = if ($isAdmin) { "HIGH" } else { "Low" }
}

Write-Host "Current User: $($currentUser.Name) (Admin: $isAdmin)" -ForegroundColor $(if ($isAdmin) { 'Red' } else { 'Green' })

Write-Host "`n--- Windows Firewall ---" -ForegroundColor Yellow
$firewall = Get-NetFirewallProfile -ErrorAction SilentlyContinue
foreach ($profile in $firewall) {
    $audit += [PSCustomObject]@{
        Category = "Firewall"
        Item = $profile.Name
        Status = if ($profile.Enabled) { "Enabled" } else { "Disabled" }
        Risk = if ($profile.Enabled) { "Low" } else { "HIGH" }
    }
    Write-Host "$($profile.Name): $($profile.Enabled)" -ForegroundColor $(if ($profile.Enabled) { 'Green' } else { 'Red' })
}

Write-Host "`n--- Critical Services ---" -ForegroundColor Yellow
$critical = @('WinDefend', 'wuauserv', 'EventLog', 'W32Time', 'BITS')
foreach ($svc in $critical) {
    $service = Get-Service -Name $svc -ErrorAction SilentlyContinue
    if ($service) {
        $risk = if ($service.Status -eq 'Running') { "Low" } else { "HIGH" }
        $audit += [PSCustomObject]@{
            Category = "Critical Services"
            Item = $svc
            Status = $service.Status
            Risk = $risk
        }
        Write-Host "$($service.Name): $($service.Status)" -ForegroundColor $(if ($service.Status -eq 'Running') { 'Green' } else { 'Red' })
    }
}

Write-Host "`n--- Open Ports ---" -ForegroundColor Yellow
$listening = Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue | 
    Select-Object -First 20 | ForEach-Object {
        $audit += [PSCustomObject]@{
            Category = "Open Ports"
            Item = "TCP $($_.LocalAddress):$($_.LocalPort)"
            Status = "Listening"
            Risk = if ($_.LocalPort -in 21,23,25,110,143,3389) { "Medium" } else { "Low" }
        }
    }
$listening | Format-Table LocalAddress, LocalPort, OwningProcess -AutoSize

Write-Host "`n--- Recent Failed Logins ---" -ForegroundColor Yellow
try {
    $failed = Get-WinEvent -FilterHashtable @{LogName='Security';ID=4625} -MaxEvents 5 -ErrorAction SilentlyContinue | 
        ForEach-Object {
            $_.TimeCreated.ToShortDateString()
        }
    if ($failed) {
        Write-Host "Found $($failed.Count) failed login attempts"
        $audit += [PSCustomObject]@{
            Category = "Security Events"
            Item = "Failed Logins"
            Status = $failed.Count
            Risk = if ($failed.Count -gt 10) { "Medium" } else { "Low" }
        }
    }
} catch {
    Write-Host "Could not read security log (requires admin)" -ForegroundColor Yellow
}

$audit | Format-Table -AutoSize

if ($ExportPath) {
    $audit | Export-Csv -Path $ExportPath -NoTypeInformation
    Write-Host "`nExported to: $ExportPath" -ForegroundColor Green
}