<#
.SYNOPSIS
    PowerShell module template

.DESCRIPTION
    Template for creating reusable PowerShell modules
#>

function Get-MyModuleInfo {
    [CmdletBinding()]
    param()
    Write-Host "My Custom Module v1.0"
}

function Invoke-MyFunction {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Input
    )
    process {
        "Processed: $Input"
    }
}

function Set-MyConfiguration {
    [CmdletBinding()]
    param(
        [hashtable]$Configuration
    )
    $script:MyConfig = $Configuration
}

function Get-MyConfiguration {
    [CmdletBinding()]
    param()
    $script:MyConfig
}

Export-ModuleMember -Function Get-MyModuleInfo, Invoke-MyFunction, Set-MyConfiguration, Get-MyConfiguration