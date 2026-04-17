# Module 22: Automation and Job Management

## Learning Objectives
By the end of this module, you will:
- Use background jobs for parallel execution
- Create and manage scheduled tasks
- Implement workflow automation
- Use job cmdlets effectively
- Handle job output and errors

## Table of Contents
1. [Background Jobs](#1-background-jobs)
2. [Job Cmdlets](#2-job-cmdlets)
3. [Scheduled Jobs](#3-scheduled-jobs)
4. [Workflows](#4-workflows)
5. [Job Management Patterns](#5-job-management-patterns)
6. [Exercises](#exercises)

---

## 1. Background Jobs

### What are Background Jobs?

Background jobs execute commands asynchronously without blocking the console.

### Job Types

| Type | Description | Cmdlets |
|------|-------------|---------|
| Local | Run locally in separate process | Start-Job |
| Remote | Run on remote computers | Invoke-Command |
| WMI | WMI queries in background | Register-WmiEvent |
| CIM | CIM queries in background | Register-CimIndicationEvent |
| Scheduled | Run at scheduled times | Register-ScheduledJob |

### Starting a Background Job

```powershell
# Start a local background job
$job = Start-Job -ScriptBlock {
    Get-Process | Select-Object -First 5
}

# Check job state
$job | Get-Job

# Receive results
Receive-Job -Job $job

# View output while running
$job | Receive-Job -Keep
```

### Job Output

```powershell
# Run long-running command
$job = Start-Job -ScriptBlock {
    1..10 | ForEach-Object {
        Start-Sleep -Seconds 1
        Write-Output "Step $_ complete"
    }
}

# Check status
Get-Job

# Get output
$job | Wait-Job | Receive-Job
```

---

## 2. Job Cmdlets

### Job Management

```powershell
# List all jobs
Get-Job

# Get specific job
Get-Job -Id 1

# Stop a job
Stop-Job -Id 1

# Remove a job
Remove-Job -Id 1

# Wait for job
Wait-Job -Id 1

# Wait with timeout
Wait-Job -Id 1 -Timeout 30
```

### Job States

| State | Description |
|-------|-------------|
| NotStarted | Job not yet started |
| Running | Job is executing |
| Completed | Job finished successfully |
| Failed | Job encountered an error |
| Stopped | Job was stopped |
| Suspended | Job is suspended (workflows) |
| Disconnected | Job disconnected (remote) |

### Complete Job Example

```powershell
# Create and manage job
$job = Start-Job -ScriptBlock {
    $result = 0
    1..100 | ForEach-Object { $result += $_ }
    $result
}

# Check if complete
while ($job.State -eq 'Running') {
    Write-Host "Still running..."
    Start-Sleep -Seconds 2
}

# Get results
if ($job.State -eq 'Completed') {
    $results = Receive-Job -Job $job
    Write-Host "Sum: $results"
}

# Clean up
Remove-Job -Job $job
```

### Job with Parameters

```powershell
$param = @{
    Name = "Server01"
    Count = 10
}

$job = Start-Job -ScriptBlock {
    param($name, $count)
    Write-Output "Processing $count items on $name"
    1..$count | ForEach-Object {
        Start-Sleep -Milliseconds 100
        Write-Progress -Activity "Processing" -PercentComplete (($_ / $count) * 100)
    }
    "Completed!"
} -ArgumentList $param.Name, $param.Count

Receive-Job -Job $job -Wait
```

### Job with Credentials

```powershell
$cred = Get-Credential

$job = Start-Job -ScriptBlock {
    Get-Service
} -Credential $cred

Get-Job -Id $job.Id | Receive-Job
```

---

## 3. Scheduled Jobs

### Scheduled Job Overview

```powershell
# Create a trigger
$trigger = New-JobTrigger -Once -At "2024-12-25 10:00"

# Create scheduled job
Register-ScheduledJob -Name "DailyReport" `
    -Trigger $trigger `
    -ScriptBlock {
        Get-Process | Export-Csv -Path C:\Reports\processes.csv -NoTypeInformation
    }

# List scheduled jobs
Get-ScheduledJob

# View job definitions
Get-ScheduledJob | Select-Object Name, Enabled, JobTriggers
```

### Trigger Types

```powershell
# One-time trigger
$trigger1 = New-JobTrigger -Once -At "2024-12-25 10:00"

# Daily trigger
$trigger2 = New-JobTrigger -Daily -At "09:00"

# Weekly trigger
$trigger3 = New-JobTrigger -Weekly -DaysOfWeek Monday, Wednesday, Friday -At "09:00"

# At startup
$trigger4 = New-JobTrigger -AtStartup

# At logon
$trigger5 = New-JobTrigger -AtLogOn

# Multiple triggers
$triggers = @(
    (New-JobTrigger -Daily -At "09:00"),
    (New-JobTrigger -Daily -At "17:00")
)
```

### Scheduled Job Options

```powershell
# Job options
$options = New-ScheduledJobOption `
    -StartIfOnBattery `
    -DontStopIfGoingOnBatteries `
    -WakeToRun `
    -RunElevated

# Create with options
Register-ScheduledJob -Name "AdminTask" `
    -Trigger $trigger `
    -ScriptBlock { Get-EventLog -LogName System -Newest 100 } `
    -ScheduledJobOption $options
```

### Managing Scheduled Jobs

```powershell
# Enable/disable
Disable-ScheduledJob -Name "DailyReport"
Enable-ScheduledJob -Name "DailyReport"

# Update trigger
$newTrigger = New-JobTrigger -Daily -At "10:00"
Set-ScheduledJob -Name "DailyReport" -Trigger $newTrigger

# Unregister
Unregister-ScheduledJob -Name "DailyReport"

# Run immediately
Start-ScheduledJob -Name "DailyReport"

# View job history
Get-ScheduledJob | Get-Job
Get-ScheduledJobOutput -JobName "DailyReport"
```

---

## 4. Workflows

### What are Workflows?

Workflows are long-running PowerShell scripts that can be paused, resumed, and checkpointed.

```powershell
Workflow Test-Workflow {
    Sequence {
        Write-Output "Starting workflow..."
        Get-Process | Select-Object -First 5
        Write-Output "Completed!"
    }
}

Test-Workflow
```

### Workflow Features

| Feature | Description |
|---------|-------------|
| Persistence | State saved automatically |
| Checkpoint | Save progress for recovery |
| Parallel | Run activities in parallel |
| Suspend/Resume | Pause and continue later |
| Remote | Execute on remote computers |
| Throttle | Limit parallel execution |

### Parallel Execution

```powershell
Workflow Process-Servers {
    parallel {
        Get-Service -ComputerName Server01
        Get-Service -ComputerName Server02
        Get-Service -ComputerName Server03
    }
}

Process-Servers
```

### ForEach -Parallel

```powershell
Workflow Restart-Services {
    param([string[]]$ComputerNames)
    
    ForEach -Parallel -ThrottleLimit 5 ($computer in $ComputerNames) {
        Write-Output "Restarting $computer..."
        Restart-Computer -ComputerName $computer -Force
    }
}

Restart-Servers -ComputerNames @('Server01', 'Server02', 'Server03', 'Server04', 'Server05')
```

### Checkpoints

```powershell
Workflow LongRunningTask {
    checkpoint
    
    Sequence {
        Write-Output "Starting task..."
        # Long running operation 1
        Start-Sleep -Seconds 5
        
        checkpoint
        
        # Long running operation 2
        Start-Sleep -Seconds 5
        
        Write-Output "Task completed"
    }
}

LongRunningTask
```

### Suspend and Resume

```powershell
# Suspend workflow
Suspend-Workflow -InputObject $workflowJob

# Resume workflow
Resume-Job -Id $jobId

# Or use job cmdlets
Get-Job | Where-Object { $_.State -eq 'Suspended' } | Resume-Job
```

---

## 5. Job Management Patterns

### Job Runner Function

```powershell
function Start-MyJob {
    param(
        [string]$Name,
        [scriptblock]$ScriptBlock,
        [int]$Timeout = 300
    )
    
    $job = Start-Job -Name $Name -ScriptBlock $ScriptBlock
    
    Write-Host "Job '$Name' started (ID: $($job.Id))"
    
    $completed = Wait-Job -Job $job -Timeout $Timeout
    
    if ($completed) {
        Write-Host "Job '$Name' completed"
        $result = Receive-Job -Job $job
        Remove-Job -Job $job
        return $result
    }
    else {
        Write-Warning "Job '$Name' timed out after $Timeout seconds"
        Stop-Job -Job $job
        Remove-Job -Job $job
        return $null
    }
}

# Usage
$result = Start-MyJob -Name "ProcessData" -ScriptBlock {
    1..100 | Measure-Object -Sum
}
```

### Multi-Server Job Runner

```powershell
function Invoke-RemoteJob {
    param(
        [Parameter(Mandatory)]
        [string[]]$ComputerNames,
        
        [Parameter(Mandatory)]
        [scriptblock]$ScriptBlock,
        
        [int]$ThrottleLimit = 5,
        
        [PSCredential]$Credential
    )
    
    $session = New-PSSession -ComputerName $ComputerNames -Credential $Credential -ErrorAction SilentlyContinue
    
    if ($session) {
        $job = Invoke-Command -Session $session -ScriptBlock $ScriptBlock -AsJob
        
        $results = $job | Wait-Job | Receive-Job
        
        Remove-PSSession -Session $session
        Remove-Job -Job $job
        
        return $results
    }
    else {
        Write-Error "Failed to create sessions to computers"
    }
}

# Usage
Invoke-RemoteJob -ComputerNames 'Server01', 'Server02' -ScriptBlock {
    Get-CimInstance Win32_OperatingSystem
} -Credential (Get-Credential)
```

### Progress Tracking

```powershell
function Start-ProgressJob {
    param(
        [int]$TotalItems = 100
    )
    
    $job = Start-Job -ScriptBlock {
        param($total)
        1..$total | ForEach-Object {
            Write-Progress -Activity "Processing items" -Status "Item $_ of $total" -PercentComplete (($_ / $total) * 100)
            Start-Sleep -Milliseconds 100
        }
        Write-Output "Done"
    } -ArgumentList $TotalItems
    
    while ((Get-Job -Id $job.Id).State -eq 'Running') {
        $output = Receive-Job -Job $job
        if ($output) {
            Write-Host $output
        }
        Start-Sleep -Milliseconds 100
    }
    
    $finalOutput = Receive-Job -Job $job
    Remove-Job -Job $job
    return $finalOutput
}
```

### Cleanup Script

```powershell
function Remove-AllJobs {
    # Remove completed jobs
    Get-Job | Where-Object { $_.State -eq 'Completed' } | Remove-Job
    
    # Remove failed jobs
    Get-Job | Where-Object { $_.State -eq 'Failed' } | Remove-Job
    
    # Stop and remove running jobs (with confirmation)
    Get-Job | Where-Object { $_.State -eq 'Running' } | ForEach-Object {
        Stop-Job -Id $_.Id
        Remove-Job -Id $_.Id
    }
}
```

---

## Module Summary

### Key Takeaways

1. **Background jobs** execute asynchronously
2. **Job cmdlets** manage job lifecycle
3. **Scheduled jobs** run at specific times
4. **Workflows** support persistence and parallelism
5. **Proper cleanup** prevents job accumulation

### Key Cmdlets

| Cmdlet | Purpose |
|--------|---------|
| `Start-Job` | Start background job |
| `Get-Job` | List jobs |
| `Receive-Job` | Get job output |
| `Wait-Job` | Wait for completion |
| `Stop-Job` | Stop running job |
| `Remove-Job` | Delete job |
| `Register-ScheduledJob` | Create scheduled job |
| `Unregister-ScheduledJob` | Remove scheduled job |

---

## Exercises

### Exercise 1: Basic Job
```powershell
# 1. Start a background job
# 2. Check its status
# 3. Receive the output
# 4. Clean up
```

### Exercise 2: Multiple Jobs
```powershell
# 1. Start 5 background jobs
# 2. Wait for all to complete
# 3. Aggregate results
# 4. Clean up
```

### Exercise 3: Scheduled Job
```powershell
# 1. Create a daily scheduled job
# 2. Test running it immediately
# 3. View job history
# 4. Remove the scheduled job
```

### Exercise 4: Parallel Workflow
```powershell
# 1. Create workflow with parallel execution
# 2. Add checkpoints
# 3. Test on multiple computers
```

---

## Additional Resources

### Official Documentation
- [about_Jobs](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_jobs)
- [about_Scheduled_Jobs](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_scheduled_jobs)
- [about_Workflows](https://learn.microsoft.com/en-us/powershell/module/psworkflow/about/about_workflows)

### Previous Module
[Module 21: Working with APIs and Web](../21-apis-web/README.md)

### Next Module
[Module 23: Testing with Pester](../23-pester-testing/README.md)
