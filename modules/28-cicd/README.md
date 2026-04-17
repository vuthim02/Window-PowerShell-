# Module 28: CI/CD and DevOps

## Learning Objectives
By the end of this module, you will:
- Understand CI/CD concepts
- Use PowerShell in build pipelines
- Create GitHub Actions workflows
- Integrate with Azure DevOps
- Implement deployment automation
- Build reusable automation scripts

## Table of Contents
1. [CI/CD Concepts](#1-cicd-concepts)
2. [GitHub Actions](#2-github-actions)
3. [Azure DevOps](#3-azure-devops)
4. [Build Scripts](#4-build-scripts)
5. [Deployment Automation](#5-deployment-automation)
6. [Testing in CI/CD](#6-testing-in-cicd)
7. [Exercises](#exercises)

---

## 1. CI/CD Concepts

### What is CI/CD?

| Concept | Description |
|---------|-------------|
| CI | Continuous Integration - Automatically build and test code |
| CD | Continuous Delivery/Deployment - Automatically release changes |

### CI Pipeline Stages

```
Code -> Build -> Test -> Deploy
```

### PowerShell in DevOps

```powershell
# PowerShell can be used for:
# - Build scripts
# - Deployment automation
# - Configuration management
# - Testing
# - Infrastructure as Code
```

### DevOps Tools Integration

| Tool | PowerShell Support |
|------|-------------------|
| GitHub Actions | Native PowerShell support |
| Azure DevOps | PowerShell tasks |
| Jenkins | PowerShell plugin |
| GitLab CI | PowerShell executor |
| TeamCity | PowerShell runner |

---

## 2. GitHub Actions

### Workflow Structure

```yaml
# .github/workflows/powershell.yml
name: PowerShell CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: windows-latest
    
    steps:
      - uses: actions/checkout@v4
      
      - name: Run PowerShell Script
        run: |
          .\build.ps1
        shell: pwsh
```

### PowerShell Action Steps

```yaml
# Multiple PowerShell steps
- name: Setup
  run: |
    Write-Host "Setting up environment"
    Install-Module Pester -Force
  shell: pwsh

- name: Test
  run: |
    Invoke-Pester -Path ./tests -Output Detailed
  shell: pwsh

- name: Deploy
  run: |
    .\deploy.ps1 -Environment Production
  shell: pwsh
```

### Using GitHub Actions PowerShell Action

```yaml
# Using PowerShell action
- name: Run PowerShell
  uses: @actions/powershell@v4
  with:
    script: |
      Write-Host "Hello from PowerShell"
      $PSVersionTable.PSVersion
```

### Matrix Strategy

```yaml
jobs:
  test:
    strategy:
      matrix:
        os: [windows-latest, ubuntu-latest]
        powershell-version: ['7.2', '7.3']
    runs-on: ${{ matrix.os }}
    steps:
      - uses: actions/checkout@v4
      
      - name: Setup PowerShell ${{ matrix.powershell-version }}
        uses: @actions/powershell-setup@v1
        with:
          version: ${{ matrix.powershell-version }}
      
      - name: Run Tests
        run: |
          Invoke-Pester -Path ./tests
        shell: pwsh
```

### Environment Variables

```yaml
- name: Configure
  run: |
    $env:BUILD_NUMBER = ${{ github.run_number }}
    $env:GITHUB_SHA = ${{ github.sha }}
    .\build.ps1
  shell: pwsh
```

### Secrets in GitHub Actions

```yaml
- name: Deploy
  run: |
    $token = $env:DEPLOY_TOKEN
    .\deploy.ps1 -Token $token
  env:
    DEPLOY_TOKEN: ${{ secrets.DEPLOY_TOKEN }}
  shell: pwsh
```

---

## 3. Azure DevOps

### PowerShell Task

```yaml
# azure-pipelines.yml
trigger:
  - main

pool:
  vmImage: 'windows-latest'

steps:
- task: PowerShell@2
  inputs:
    filePath: 'build.ps1'
    arguments: '-BuildMode Release'
  displayName: 'Build Project'

- task: PowerShell@2
  inputs:
    filePath: 'test.ps1'
  displayName: 'Run Tests'

- task: PublishTestResults@2
  inputs:
    testResultsFormat: 'NUnit'
    testResultsFiles: '**/test-results.xml'
```

### Inline PowerShell

```yaml
- task: PowerShell@2
  displayName: 'Create Resource Group'
  inputs:
    targetType: 'inline'
    script: |
      $rgName = "rg-$(Build.BuildNumber)"
      New-AzResourceGroup -Name $rgName -Location eastus
      Write-Host "##vso[task.setvariable variable=rgName;]$rgName"
```

### Azure PowerShell Task

```yaml
- task: AzurePowerShell@5
  inputs:
    azureSubscription: 'Azure Service Connection'
    scriptType: 'FilePath'
    scriptPath: 'deploy.ps1'
    arguments: '-Environment Production'
    azurePowerShellVersion: 'LatestVersion'
```

---

## 4. Build Scripts

### Basic Build Script

```powershell
# build.ps1

[CmdletBinding()]
param(
    [ValidateSet('Debug', 'Release')]
    [string]$BuildMode = 'Release'
)

Write-Host "Starting build in $BuildMode mode" -ForegroundColor Cyan

# Clean
Write-Host "Cleaning previous build..."
if (Test-Path "./dist") {
    Remove-Item -Path "./dist" -Recurse -Force
}
New-Item -Path "./dist" -ItemType Directory -Force | Out-Null

# Restore dependencies
Write-Host "Restoring dependencies..."
# Add your restore logic here

# Build
Write-Host "Building project..."
# Add your build logic here

# Test
Write-Host "Running tests..."
Invoke-Pester -Path "./tests" -Output Detailed

# Package
Write-Host "Packaging..."
# Add packaging logic here

Write-Host "Build completed!" -ForegroundColor Green
```

### Advanced Build Script

```powershell
# build.ps1

[CmdletBinding()]
param(
    [string]$Configuration = 'Release',
    [string]$OutputPath = './dist',
    [switch]$SkipTests,
    [switch]$Publish
)

$ErrorActionPreference = 'Stop'
$startTime = Get-Date

function Write-Step {
    param([string]$Message)
    Write-Host "`n==> $Message" -ForegroundColor Yellow
}

function Write-Success {
    param([string]$Message)
    Write-Host "✓ $Message" -ForegroundColor Green
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Build Script - Configuration: $Configuration" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

try {
    # Clean
    Write-Step "Cleaning output directory"
    if (Test-Path $OutputPath) {
        Remove-Item -Path $OutputPath -Recurse -Force
    }
    New-Item -Path $OutputPath -ItemType Directory -Force | Out-Null
    Write-Success "Clean completed"
    
    # Test
    if (-not $SkipTests) {
        Write-Step "Running tests"
        $testResult = Invoke-Pester -Path './tests' -PassThru
        if ($testResult.FailedCount -gt 0) {
            throw "Tests failed: $($testResult.FailedCount) failures"
        }
        Write-Success "All tests passed"
    }
    
    # Build
    Write-Step "Building project"
    # Build logic here
    Write-Success "Build completed"
    
    # Publish
    if ($Publish) {
        Write-Step "Publishing artifacts"
        # Publish logic here
        Write-Success "Published successfully"
    }
    
    $duration = (Get-Date) - $startTime
    Write-Host "`n========================================" -ForegroundColor Green
    Write-Host " Build completed in $($duration.ToString('mm\:ss'))" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
}
catch {
    Write-Host "`nBuild failed: $_" -ForegroundColor Red
    exit 1
}
```

---

## 5. Deployment Automation

### Deployment Script Template

```powershell
# deploy.ps1

[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateSet('Development', 'Staging', 'Production')]
    [string]$Environment,
    
    [string]$Version = 'latest',
    
    [switch]$WhatIf
)

$ErrorActionPreference = 'Stop'

# Configuration
$config = @{
    Development = @{
        ResourceGroup = 'rg-dev'
        Location = 'eastus'
        WebAppName = 'app-dev'
    }
    Staging = @{
        ResourceGroup = 'rg-staging'
        Location = 'eastus'
        WebAppName = 'app-staging'
    }
    Production = @{
        ResourceGroup = 'rg-prod'
        Location = 'eastus'
        WebAppName = 'app-prod'
    }
}

$envConfig = $config[$Environment]

Write-Host "Deploying to $Environment environment" -ForegroundColor Cyan
Write-Host "Version: $Version"

if ($WhatIf) {
    Write-Host "[WhatIf] Would deploy to:" -ForegroundColor Yellow
    Write-Host "  Resource Group: $($envConfig.ResourceGroup)"
    Write-Host "  Location: $($envConfig.Location)"
    Write-Host "  Web App: $($envConfig.WebAppName)"
    return
}

try {
    # Deploy
    Write-Host "Deploying resources..."
    
    # Connect to Azure
    Connect-AzAccount -Identity
    
    # Create resource group if needed
    if (-not (Get-AzResourceGroup -Name $envConfig.ResourceGroup -ErrorAction SilentlyContinue)) {
        New-AzResourceGroup -Name $envConfig.ResourceGroup -Location $envConfig.Location
    }
    
    # Deploy template
    New-AzResourceGroupDeployment `
        -ResourceGroupName $envConfig.ResourceGroup `
        -TemplateFile './azuredeploy.json' `
        -TemplateParameterFile "./parameters-$Environment.json"
    
    Write-Host "Deployment completed!" -ForegroundColor Green
}
catch {
    Write-Host "Deployment failed: $_" -ForegroundColor Red
    throw
}
```

### Rollback Script

```powershell
# rollback.ps1

[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$ResourceGroup,
    
    [string]$PreviousVersion
)

Write-Host "Starting rollback for $ResourceGroup" -ForegroundColor Yellow

# Get deployment history
$deployments = Get-AzResourceGroupDeployment `
    -ResourceGroupName $ResourceGroup `
    | Sort-Object Timestamp -Descending

if ($deployments.Count -eq 0) {
    throw "No deployments found"
}

# Find previous successful deployment
$previousDeployment = $deployments | 
    Where-Object { $_.ProvisioningState -eq 'Succeeded' } |
    Select-Object -First 2 -Skip 1

if (-not $previousDeployment) {
    throw "No previous deployment found to rollback to"
}

Write-Host "Rolling back to: $($previousDeployment.DeploymentName)"

# Redeploy
$output = Measure-Command {
    New-AzResourceGroupDeployment `
        -ResourceGroupName $ResourceGroup `
        -TemplateUri $previousDeployment.Outputs['templateUri'].Value `
        -Mode Incremental
}

Write-Host "Rollback completed in $($output.TotalSeconds) seconds" -ForegroundColor Green
```

---

## 6. Testing in CI/CD

### CI Test Script

```powershell
# test-ci.ps1

[CmdletBinding()]
param(
    [string]$OutputPath = "./test-results/results.xml",
    [switch]$Coverage
)

$ErrorActionPreference = 'Continue'

Write-Host "Running tests in CI mode" -ForegroundColor Cyan

# Ensure output directory
$outputDir = Split-Path $OutputPath -Parent
if (-not (Test-Path $outputDir)) {
    New-Item -Path $outputDir -ItemType Directory -Force | Out-Null
}

# Run Pester with CI settings
$pesterParams = @{
    Path = './tests'
    OutputFile = $OutputPath
    OutputFormat = 'NUnitXml'
    PassThru = $true
}

if ($Coverage) {
    $pesterParams['CodeCoverage'] = @(
        './src/**/*.ps1'
    )
    $pesterParams['CodeCoverageOutputFile'] = "./test-results/coverage.xml"
}

$result = Invoke-Pester @pesterParams

# Output summary
Write-Host "`nTest Summary:" -ForegroundColor Yellow
Write-Host "  Total: $($result.TotalCount)"
Write-Host "  Passed: $($result.PassedCount)" -ForegroundColor Green
Write-Host "  Failed: $($result.FailedCount)" -ForegroundColor $(if ($result.FailedCount -gt 0) { 'Red' } else { 'Green' })
Write-Host "  Skipped: $($result.SkippedCount)"

# Exit with appropriate code
if ($result.FailedCount -gt 0) {
    Write-Host "`nTests failed!" -ForegroundColor Red
    exit 1
}

Write-Host "`nAll tests passed!" -ForegroundColor Green
exit 0
```

### Quality Gates

```powershell
# quality-gate.ps1

[CmdletBinding()]
param(
    [string]$TestResultsPath = "./test-results/results.xml",
    [string]$CoveragePath = "./test-results/coverage.xml",
    [int]$MinCoverage = 80
)

function Test-QualityGate {
    param([string]$Name, [bool]$Passed, [string]$Details)
    
    if ($Passed) {
        Write-Host "✓ $Name" -ForegroundColor Green
    } else {
        Write-Host "✗ $Name: $Details" -ForegroundColor Red
    }
    return $Passed
}

$results = @()
$failed = $false

# Check test results exist
Write-Host "Checking quality gates..." -ForegroundColor Cyan

# Test coverage
if (Test-Path $CoveragePath) {
    $coverage = [xml](Get-Content $CoveragePath)
    $coveragePercent = [math]::Round(($coverage.CoverageReport.Package | Measure-Object -Property LineCoverage -Average).Average, 2)
    
    if (-not (Test-QualityGate "Code Coverage ($coveragePercent%)" ($coveragePercent -ge $MinCoverage) "Required: $MinCoverage%")) {
        $failed = $true
    }
}
else {
    Write-Host "⚠ Coverage report not found" -ForegroundColor Yellow
}

# Check for errors in build
$hasErrors = Get-Content ./build-errors.log -ErrorAction SilentlyContinue
if ($hasErrors) {
    if (-not (Test-QualityGate "Build Errors" $false "Errors found in build log")) {
        $failed = $true
    }
}

if ($failed) {
    Write-Host "`nQuality gates failed!" -ForegroundColor Red
    exit 1
}

Write-Host "`nAll quality gates passed!" -ForegroundColor Green
exit 0
```

---

## Module Summary

### Key Takeaways

1. **CI/CD** automates build, test, and deployment
2. **GitHub Actions** provides native PowerShell support
3. **Azure DevOps** offers PowerShell tasks
4. **Build scripts** automate compilation and packaging
5. **Quality gates** enforce standards

### Key Integrations

| Platform | PowerShell Support |
|----------|-------------------|
| GitHub Actions | Native shell: pwsh |
| Azure DevOps | PowerShell@2 task |
| Jenkins | PowerShell plugin |
| GitLab | PowerShell executor |

---

## Exercises

### Exercise 1: GitHub Actions
```powershell
# 1. Create a GitHub workflow
# 2. Add PowerShell steps
# 3. Run tests in CI
```

### Exercise 2: Build Script
```powershell
# 1. Create build.ps1 script
# 2. Add clean, build, test stages
# 3. Add error handling
```

### Exercise 3: Deployment Script
```powershell
# 1. Create deployment script
# 2. Add environment parameters
# 3. Add WhatIf support
```

### Exercise 4: Quality Gates
```powershell
# 1. Create quality gate script
# 2. Check test coverage
# 3. Enforce minimum standards
```

---

## Additional Resources

### Official Documentation
- [GitHub Actions](https://docs.github.com/en/actions)
- [Azure Pipelines](https://docs.microsoft.com/en-us/azure/devops/pipelines/)

### Previous Module
[Module 27: Azure PowerShell](../27-azure-powershell/README.md)

### Complete Course
[Back to Course Overview](../README.md)
