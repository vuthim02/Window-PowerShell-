# Module 23: Testing with Pester

## Learning Objectives
By the end of this module, you will:
- Understand testing fundamentals
- Install and use Pester framework
- Write unit tests
- Write integration tests
- Mock functions and cmdlets
- Generate test reports

## Table of Contents
1. [Introduction to Testing](#1-introduction-to-testing)
2. [Getting Started with Pester](#2-getting-started-with-pester)
3. [Writing Tests](#3-writing-tests)
4. [Assertions](#4-assertions)
5. [Mocking](#5-mocking)
6. [Setup and Teardown](#6-setup-and-teardown)
7. [Test Coverage](#7-test-coverage)
8. [Exercises](#exercises)

---

## 1. Introduction to Testing

### Why Test?

| Benefit | Description |
|---------|-------------|
| Confidence | Know your code works |
| Regression | Catch bugs before deployment |
| Documentation | Tests document behavior |
| Refactoring | Safely change code |

### Test Types

| Type | Description | Speed |
|------|-------------|-------|
| Unit | Test single functions | Fast |
| Integration | Test components together | Medium |
| Acceptance | Test user requirements | Slow |
| End-to-End | Test complete flows | Slowest |

### Testing Pyramid

```
        /\
       /  \
      / E2E \       <- Few tests
     /--------\
    /Integration\   <- Some tests
   /------------\
  /   Unit Tests  \  <- Many tests
 /----------------\
```

---

## 2. Getting Started with Pester

### What is Pester?

Pester is PowerShell's testing framework for writing and running tests.

### Installing Pester

```powershell
# Install from PowerShell Gallery (PowerShell 5.1+)
Install-Module -Name Pester -Force -SkipPublisherCheck

# Update Pester
Update-Module -Name Pester

# Check version
Get-Module Pester -ListAvailable
```

### Pester Version Differences

| Feature | Pester 4 | Pester 5 |
|---------|----------|----------|
| Discovery | Automatic | Explicit blocks |
| Configuration | Limited | New- PesterConfiguration |
| Mock | InModuleScope | InModuleScope |
| Setup | BeforeEach | BeforeAll, BeforeEach |

### Basic Test File Structure

```powershell
# MyModule.Tests.ps1

BeforeAll {
    # Setup code runs once before all tests
    . $PSScriptRoot\..\MyModule.ps1
}

Describe "MyModule" {
    It "Does something expected" {
        # Test code
        $result = My-Function
        $result | Should -Be "Expected"
    }
}

AfterAll {
    # Cleanup code runs once after all tests
}
```

### Running Tests

```powershell
# Run all tests in current directory
Invoke-Pester

# Run specific test file
Invoke-Pester -Path .\MyModule.Tests.ps1

# Run with output
Invoke-Pester -Output Detailed

# Run and generate report
Invoke-Pester -Path .\Tests -OutputFormat NUnitXml -OutputFile .\test-results.xml
```

---

## 3. Writing Tests

### Describe Block

Groups related tests:

```powershell
Describe "String Functions" {
    It "Tests string reversal" {
        # Test code here
    }
    
    It "Tests string length" {
        # Another test
    }
}
```

### Context Block

Groups tests within Describe:

```powershell
Describe "Calculator" {
    Context "Addition" {
        It "Adds positive numbers" {
            # Test addition
        }
        
        It "Adds negative numbers" {
            # Test negative addition
        }
    }
    
    Context "Division" {
        It "Divides numbers" {
            # Test division
        }
    }
}
```

### It Block

Individual test:

```powershell
It "<Test description>" -TestCases @(
    @{Input = 1; Expected = 2}
    @{Input = 2; Expected = 4}
) {
    param($Input, $Expected)
    
    $result = $Input * 2
    $result | Should -Be $Expected
}
```

### Test Cases

Run same test with different inputs:

```powershell
Describe "Math Operations" {
    It "Multiplies <a> by <b> to get <result>" -TestCases @(
        @{a = 2; b = 3; result = 6}
        @{a = 5; b = 5; result = 25}
        @{a = 0; b = 10; result = 0}
        @{a = -1; b = 5; result = -5}
    ) {
        param($a, $b, $result)
        
        ($a * $b) | Should -Be $result
    }
}
```

---

## 4. Assertions

### Common Assertions

```powershell
# Equality
$result | Should -Be 42
$result | Should -Not -Be 0

# Null
$result | Should -BeNullOrEmpty
$result | Should -Not -BeNullOrEmpty

# Boolean
$true | Should -BeTrue
$false | Should -BeFalse

# Greater/Less than
5 | Should -BeGreaterThan 3
5 | Should -BeGreaterOrEqual 5
5 | Should -BeLessThan 10
5 | Should -BeLessOrEqual 5

# String
"Hello" | Should -Be "Hello"
"Hello" | Should -Not -Be "hello"
"Hello World" | Should -Match "World"
"hello" | Should -Match "^[a-z]+$"

# Arrays
@(1, 2, 3) | Should -Contain 2
@(1, 2, 3) | Should -Not -Contain 4
@(1, 2, 3) | Should -Be @($1, $2, $3)

# Type
$result | Should -BeOfType [string]
$result.GetType().Name | Should -Be "String"

# Throw
{ Throw-Error } | Should -Throw
{ Throw-Error } | Should -Throw "Specific error"
{ Get-Item "C:\nonexistent" } | Should -Not -Throw

# File/Path
"C:\test.txt" | Should -Exist
"C:\test.txt" | Should -Not -Exist

# In
"apple" | Should -BeIn @(1, 2, 3)  # Fails
"apple" | Should -BeIn @("apple", "banana")

# Like/ExactlyLike
"hello" | Should -BeLike "*ello*"
"hello" | Should -BeExactly "hello"
```

### Combining Assertions

```powershell
It "Validates user object" {
    $user = Get-User -Id 1
    
    $user | Should -Not -BeNullOrEmpty
    $user.Name | Should -Match "^[A-Za-z]+$"
    $user.Age | Should -BeGreaterThan 0
    $user.Age | Should -BeLessOrEqual 150
}
```

### Pester 4 vs Pester 5 Syntax

```powershell
# Pester 4 (old)
$result | Should Be 42
$result | Should Not BeNullOrEmpty
{ throw } | Should Throw

# Pester 5 (current recommended)
$result | Should -Be 42
$result | Should -Not -BeNullOrEmpty
{ throw } | Should -Throw
```

---

## 5. Mocking

### What is Mocking?

Mocking replaces real functions with fake implementations during testing.

### Basic Mock

```powershell
BeforeAll {
    Mock Get-Process { return [PSCustomObject]@{ Name = "Mocked"; Id = 123 } }
}

Describe "MyFunction" {
    It "Uses mocked Get-Process" {
        $result = My-Function
        
        Should -Invoke Get-Process -Times 1 -Exactly
    }
}
```

### Mocking Cmdlets

```powershell
Describe "Service Manager" {
    BeforeAll {
        Mock Get-Service {
            return [PSCustomObject]@{
                Name = "MockService"
                Status = "Running"
            }
        }
    }
    
    It "Gets services" {
        $services = Get-Service
        
        $services | Should -Not -BeNullOrEmpty
        $services.Name | Should -Be "MockService"
    }
}
```

### Verifying Mock Calls

```powershell
It "Calls Get-Process exactly once" {
    My-Function
    
    Should -Invoke Get-Process -Times 1 -Exactly
}

It "Calls Get-Process with specific parameter" {
    My-Function
    
    Should -Invoke Get-Process -ParameterFilter { $Name -eq "notepad" }
}
```

### Mock with Parameters

```powershell
BeforeAll {
    Mock Get-Content {
        param($Path)
        
        if ($Path -eq "C:\config.json") {
            return '{"setting": "value"}'
        }
        throw "Unexpected path: $Path"
    }
}

It "Reads config file" {
    $result = Get-Content -Path "C:\config.json"
    
    $result | Should -Match "setting"
}
```

### Remove Mock

```powershell
Describe "After Mock Test" {
    It "Uses real Get-Date" {
        Remove-Mock Get-Date
        
        { Get-Date } | Should -Not -Throw
    }
}
```

### InModuleScope

Mock in the same module:

```powershell
# MyModule.psm1
function Get-Data {
    return Invoke-RestMethod -Uri "https://api.example.com"
}

Export-ModuleMember -Function Get-Data

# MyModule.Tests.ps1
BeforeAll {
    . "$PSScriptRoot\MyModule.psm1"
}

Describe "MyModule" {
    InModuleScope MyModule {
        Mock Invoke-RestMethod {
            return @{ data = "mocked" }
        }
        
        It "Uses mocked API call" {
            $result = Get-Data
            $result.data | Should -Be "mocked"
        }
    }
}
```

---

## 6. Setup and Teardown

### BeforeAll

Runs once before all tests in block:

```powershell
Describe "Database Tests" {
    BeforeAll {
        $connection = New-DbConnection
        $connection | Should -Not -BeNullOrEmpty
    }
    
    It "Connects to database" {
        $connection.State | Should -Be "Open"
    }
}
```

### AfterAll

Runs once after all tests:

```powershell
Describe "Cleanup Tests" {
    BeforeAll {
        $tempFile = New-TempFile
    }
    
    It "Creates temp file" {
        Test-Path $tempFile | Should -Be $true
    }
    
    AfterAll {
        Remove-Item $tempFile -Force
    }
}
```

### BeforeEach

Runs before each test:

```powershell
Describe "Counter Tests" {
    BeforeEach {
        $script:counter = 0
    }
    
    It "Increments counter" {
        $script:counter++
        $script:counter | Should -Be 1
    }
    
    It "Resets to zero before test" {
        $script:counter | Should -Be 0
    }
}
```

### AfterEach

Runs after each test:

```powershell
Describe "Log Tests" {
    BeforeAll {
        $logFile = "C:\temp\test.log"
    }
    
    AfterEach {
        if (Test-Path $logFile) {
            Remove-Item $logFile -Force
        }
    }
    
    It "Writes to log" {
        Write-Log "Test message"
        Test-Path $logFile | Should -Be $true
    }
}
```

### Nested Contexts

```powershell
Describe "Outer" {
    BeforeAll { Write-Output "Outer BeforeAll" }
    AfterAll { Write-Output "Outer AfterAll" }
    BeforeEach { Write-Output "Outer BeforeEach" }
    AfterEach { Write-Output "Outer AfterEach" }
    
    Context "Inner 1" {
        BeforeEach { Write-Output "Inner1 BeforeEach" }
        
        It "Test 1" {
            # Runs: Outer BeforeAll, Inner1 BeforeEach
            # Then test
            # Then: Outer AfterEach
        }
    }
    
    Context "Inner 2" {
        It "Test 2" {
            # Runs: Outer BeforeAll, Inner2 BeforeEach
            # Then test
            # Then: Outer AfterEach
        }
    }
    
    # AfterAll: Outer AfterAll
}
```

---

## 7. Test Coverage

### Coverage Report

```powershell
# Run with coverage
Invoke-Pester -Path .\Tests -CoverageReport

# Get coverage for specific functions
Invoke-Pester -Path .\Tests -CodeCoverage .\MyModule.ps1

# Detailed coverage report
Invoke-Pester -Path .\Tests -CodeCoverage @{
    Path = ".\MyModule.ps1"
    Recurse = $true
}
```

### Coverage File

```powershell
# test.coveragedata.json
@{
    start = "2024-01-01T00:00:00Z"
    end = "2024-01-01T01:00:00Z"
    duration = 3600
    workingDirectory = "C:\Project"
    command = "Invoke-Pester -Coverage"
}
```

---

## Module Summary

### Key Takeaways

1. **Pester** is PowerShell's testing framework
2. **Describe/Context** organize tests
3. **It** contains individual test cases
4. **Should** provides assertions
5. **Mock** replaces dependencies
6. **BeforeAll/AfterAll** run once
7. **BeforeEach/AfterEach** run per test

### Key Cmdlets

| Cmdlet | Purpose |
|--------|---------|
| `Invoke-Pester` | Run tests |
| `Describe` | Group tests |
| `Context` | Sub-group tests |
| `It` | Single test |
| `Should` | Assertions |
| `Mock` | Mock dependencies |
| `BeforeAll` | Setup before all tests |
| `BeforeEach` | Setup before each test |

---

## Exercises

### Exercise 1: Basic Test
```powershell
# 1. Create a simple function
# 2. Write tests for it
# 3. Run the tests
# 4. Fix a failing test
```

### Exercise 2: Test a Module
```powershell
# 1. Create a module with 3 functions
# 2. Write tests for each function
# 3. Use assertions properly
```

### Exercise 3: Mocking
```powershell
# 1. Mock Get-Date
# 2. Test a time-sensitive function
# 3. Verify mock was called
```

### Exercise 4: Test Cases
```powershell
# 1. Create parameterized tests
# 2. Test multiple input/output pairs
# 3. Cover edge cases
```

---

## Additional Resources

### Official Documentation
- [Pester Documentation](https://pester.dev/)
- [Pester GitHub](https://github.com/pester/Pester)

### Video Reference
- [Advanced PowerShell Scripting Full Course](https://youtu.be/UmdLzbDYReM)

### Previous Module
[Module 22: Automation and Job Management](../22-automation-jobs/README.md)

### Next Module
[Module 24: Script Analysis and Best Practices](../24-script-analysis/README.md)
