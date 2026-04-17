<#
.SYNOPSIS
    Run commands in parallel

.DESCRIPTION
    Executes scripts in parallel using runspaces
#>
param(
    [Parameter(Mandatory)]
    [scriptblock]$ScriptBlock,
    
    [int]$ThrottleLimit = 5,
    
    [int]$IterationCount = 10
)

$runspacePool = [runspacefactory]::CreateRunspacePool(1, $ThrottleLimit)
$runspacePool.Open()

$jobs = for ($i = 1; $i -le $IterationCount; $i++) {
    $powershell = [powershell]::Create().AddScript($ScriptBlock).AddParameter('Index', $i)
    $powershell.RunspacePool = $runspacePool
    $asyncResult = $powershell.BeginInvoke()
    
    [PSCustomObject]@{
        Index = $i
        PowerShell = $powershell
        AsyncResult = $asyncResult
    }
}

$results = foreach ($job in $jobs) {
    $job.PowerShell.EndInvoke($job.AsyncResult)
    $job.PowerShell.Dispose()
}

$runspacePool.Close()
$runspacePool.Dispose()

$results