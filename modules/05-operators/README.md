# Module 5: Operators and Expressions

## Learning Objectives
By the end of this module, you will:
- Master arithmetic operators
- Understand comparison operators
- Use logical operators effectively
- Work with string operators
- Understand bitwise operators
- Use special operators

## Table of Contents
1. [Arithmetic Operators](#1-arithmetic-operators)
2. [Comparison Operators](#2-comparison-operators)
3. [Logical Operators](#3-logical-operators)
4. [String Operators](#4-string-operators)
5. [Bitwise Operators](#5-bitwise-operators)
6. [Special Operators](#6-special-operators)
7. [Operator Precedence](#7-operator-precedence)
8. [Exercises](#exercises)

---

## 1. Arithmetic Operators

### Basic Math Operators

| Operator | Description | Example | Result |
|----------|-------------|---------|--------|
| `+` | Addition | 10 + 5 | 15 |
| `-` | Subtraction | 10 - 5 | 5 |
| `*` | Multiplication | 10 * 5 | 50 |
| `/` | Division | 10 / 5 | 2 |
| `%` | Modulo | 10 % 3 | 1 |

### Numeric Examples

```powershell
# Basic operations
$a = 10
$b = 3

$a + $b   # 13
$a - $b   # 7
$a * $b   # 30
$a / $b   # 3.333...
$a % $b   # 1
```

### Compound Assignment

```powershell
$a = 10
$a += 5    # $a = $a + 5 = 15
$a -= 3    # $a = $a - 3 = 12
$a *= 2    # $a = $a * 2 = 24
$a /= 4    # $a = $a / 4 = 6
$a %= 5    # $a = $a % 5 = 1
```

### String Concatenation

```powershell
# With +
"Hello " + "World"           # "Hello World"
"Count: " + 42               # "Count: 42"

# With +=
$text = "Hello"
$text += " World"            # "Hello World"
```

### Array Operations

```powershell
# With +
@(1, 2) + @(3, 4)           # @(1, 2, 3, 4)
$array = @(1, 2)
$array += 3                  # @(1, 2, 3)
$array += @(4, 5)            # @(1, 2, 3, 4, 5)
```

### Date Operations

```powershell
# Add days
(Get-Date) + (New-TimeSpan -Days 7)

# Add hours
(Get-Date).AddHours(5)

# Subtract dates
(Get-Date) - (Get-Date "2024-01-01")
```

---

## 2. Comparison Operators

### Equality Operators

| Operator | Description | Example | Result |
|----------|-------------|---------|--------|
| `-eq` | Equal | 10 -eq 10 | $true |
| `-ne` | Not equal | 10 -ne 5 | $true |
| `-eq` | Equal (case-insensitive) | "ABC" -eq "abc" | $true |
| `-ceq` | Equal (case-sensitive) | "ABC" -ceq "abc" | $false |
| `-ieq` | Equal (case-insensitive) | "ABC" -ieq "abc" | $true |

### Comparison Operators

| Operator | Description | Example | Result |
|----------|-------------|---------|--------|
| `-gt` | Greater than | 10 -gt 5 | $true |
| `-ge` | Greater or equal | 10 -ge 10 | $true |
| `-lt` | Less than | 10 -lt 5 | $false |
| `-le` | Less or equal | 10 -le 10 | $true |

### String Comparison

```powershell
# Case-insensitive (default)
"abc" -eq "ABC"     # $true
"abc" -ne "ABC"     # $false

# Case-sensitive
"abc" -ceq "ABC"    # $false
"abc" -cne "ABC"    # $true
```

### Numeric Comparison

```powershell
# Simple comparisons
10 -gt 5           # $true
10 -lt 5            # $false
10 -ge 10           # $true
5 -le 5             # $true

# In conditions
$score = 85
if ($score -ge 70) {
    Write-Host "Passed"
}

# Chaining comparisons (PowerShell 7+)
5 -lt 10 -lt 20     # $true (5 < 10 < 20)
```

### Object Comparison

```powershell
# Compare entire objects
$a = 1, 2, 3
$b = 1, 2, 3
$a -eq $b           # $true

$a = 1, 2, 3
$b = 1, 2, 4
$a -eq $b           # $false
```

### Containment Operators

| Operator | Description | Example |
|----------|-------------|---------|
| `-contains` | Array contains value | $arr -contains 5 |
| `-notcontains` | Array doesn't contain | $arr -notcontains 5 |
| `-in` | Value in array | 5 -in $arr |
| `-notin` | Value not in array | 5 -notin $arr |

```powershell
# -contains / -in
$colors = "red", "green", "blue"
$colors -contains "red"       # $true
"red" -in $colors             # $true

# -notcontains / -notin
$colors -notcontains "yellow" # $true
"yellow" -notin $colors       # $true
```

### Wildcard Comparison

| Operator | Description | Example |
|----------|-------------|---------|
| `-like` | Wildcard match | "file.txt" -like "*.txt" |
| `-notlike` | No wildcard match | "file.txt" -notlike "*.log" |
| `-match` | Regex match | "abc123" -match "\d+" |
| `-notmatch` | No regex match | "abc123" -notmatch "[a-z]" |

```powershell
# Wildcard examples
"file.txt" -like "*.txt"           # $true
"file.txt" -like "file*"           # $true
"file.txt" -like "*.log"           # $false

# Regex examples
"abc123" -match "\d+"             # $true
"abc123" -match "^[a-z]+$"        # $false
"john@example.com" -match "^\S+@\S+\.\S+$"  # $true
```

---

## 3. Logical Operators

### Logical Operators Table

| Operator | Description | Example |
|----------|-------------|---------|
| `-and` | Logical AND | $true -and $false |
| `-or` | Logical OR | $true -or $false |
| `-not` | Logical NOT | -not $true |
| `-xor` | Logical XOR | $true -xor $false |
| `!` | NOT shortcut | !$false |

### AND Operations

```powershell
# Both must be true
$true -and $true      # $true
$true -and $false     # $false
$false -and $true     # $false
$false -and $false    # $false
```

### OR Operations

```powershell
# At least one must be true
$true -or $true       # $true
$true -or $false      # $true
$false -or $true      # $true
$false -or $false     # $false
```

### NOT Operations

```powershell
# Negates value
-not $true            # $false
-not $false           # $true
!$false               # $true
```

### XOR Operations

```powershell
# Exactly one must be true
$true -xor $false     # $true
$false -xor $true     # $true
$true -xor $true      # $false
$false -xor $false    # $false
```

### Combining Operators

```powershell
# Complex conditions
($age -ge 18) -and ($age -lt 65)
($isAdmin -eq $true) -or ($isManager -eq $true)
-not ($isBanned)
($hasLicense) -and (($hasInsurance) -or ($isSelfInsured))
```

### Short-Circuit Evaluation

PowerShell stops evaluating as soon as result is determined:

```powershell
# In AND, if first is false, second isn't evaluated
if (($false) -and (Get-Process -Name NonExistent)) {
    # This won't run because first is false
}

# In OR, if first is true, second isn't evaluated
if ($true -or (Get-Process -Name NonExistent)) {
    # This runs because first is true
}
```

---

## 4. String Operators

### Replacement Operator

| Operator | Description |
|----------|-------------|
| `-replace` | Replace using regex (case-insensitive) |
| `-creplace` | Replace using regex (case-sensitive) |
| `-replace` | With captures: $1, $2 |

```powershell
# Basic replacement
"Hello World" -replace "World", "PowerShell"
"file.txt" -replace "\.txt$", ".log"

# Case-insensitive (default)
"ABC" -replace "a", "x"    # xBC

# Case-sensitive
"ABC" -creplace "a", "x"   # ABC

# Using regex groups
"John Smith" -replace "(\w+) (\w+)", '$2, $1'    # Smith, John

# Using numbered groups
"ABC123" -replace "([A-Z]+)(\d+)", '${1}_$2'     # ABC_123
```

### Split and Join

#### Split Operator

```powershell
# Split by delimiter
"one,two,three" -split ","
"a b c d" -split " "

# Split with regex
"abc123def456" -split "\d+"

# Limit splits
"a,b,c,d" -split ",", 2        # @("a", "b,c,d")

# Splitlines
"line1`nline2`r`nline3" -split "`r?`n"
```

#### Join Operator

```powershell
# Join array elements
"a", "b", "c" -join ","
"one", "two" -join "-"
@(1, 2, 3) -join ""
```

### Format Operator

```powershell
# -f operator
"{0} {1}" -f "Hello", "World"
"Value: {0}" -f 42
"{0:N2}" -f 3.14159          # 3.14
"{0:P}" -f 0.25              # 25.00%
"{0:yyyy-MM-dd}" -f (Get-Date)

# Multiple values
"{0} {1} {2}" -f "A", "B", "C"
"{0,10}" -f "Right"          # Padded right
"{0,-10}" -f "Left"           # Padded left
```

### Contains in Strings

```powershell
# Check if string contains substring
"Hello World" -like "*World*"
"Hello World".Contains("World")    # .NET method

# Case-insensitive contains
"Hello World" -clike "*world*"     # $false
"Hello World" -ilike "*world*"     # $true
```

### String Methods

```powershell
$s = "Hello World"

# Case conversion
$s.ToUpper()          # HELLO WORLD
$s.ToLower()          # hello world

# Search
$s.IndexOf("World")  # 6
$s.Contains("World") # $true
$s.StartsWith("He")  # $true
$s.EndsWith("ld")    # $true

# Manipulation
$s.Substring(0, 5)   # Hello
$s.Remove(5)         # Hello
$s.Insert(5, " ")    # Hello  World
$s.Replace("World", "PowerShell")
$s.Trim()            # Remove leading/trailing spaces
$s.Split(" ")        # @("Hello", "World")

# Formatting
$s.PadLeft(15)       # "    Hello World"
$s.PadRight(15)      # "Hello World    "
```

---

## 5. Bitwise Operators

### Bitwise Operators Table

| Operator | Description | Example |
|----------|-------------|---------|
| `-band` | Bitwise AND | 10 -band 6 |
| `-bor` | Bitwise OR | 10 -bor 6 |
| `-bxor` | Bitwise XOR | 10 -bxor 6 |
| `-bnot` | Bitwise NOT | -bnot 10 |
| `-shl` | Shift left | 1 -shl 2 |
| `-shr` | Shift right | 4 -shr 1 |

### Binary Representations

```powershell
# Decimal to binary
[Convert]::ToString(10, 2)    # 1010
[Convert]::ToString(6, 2)    # 0110

# Binary to decimal
[Convert]::ToInt32("1010", 2) # 10
```

### AND Operation

```powershell
# 10 = 1010
# 6  = 0110
# ---------
#     0010 = 2
10 -band 6     # 2
```

### OR Operation

```powershell
# 10 = 1010
# 6  = 0110
# ---------
#     1110 = 14
10 -bor 6      # 14
```

### XOR Operation

```powershell
# 10 = 1010
# 6  = 0110
# ---------
#     1100 = 12
10 -bxor 6     # 12
```

### Shift Operations

```powershell
# Shift left (multiply by 2^n)
1 -shl 2       # 4 (binary: 001 to 100)
8 -shl 3       # 64 (8 * 8)

# Shift right (divide by 2^n)
16 -shr 1      # 8
16 -shr 2      # 4
```

### Common Uses

```powershell
# Check if bit is set
$flag = 10  # 1010
$flag -band 8    # 8 (true if bit 3 is set)
$flag -band 4    # 0 (false if bit 2 is set)

# Set bits
$flags = 0
$flags = $flags -bor 1   # Set bit 0
$flags = $flags -bor 2   # Set bit 1

# File permissions (common pattern)
$Read = 4
$Write = 2
$Execute = 1
$perms = $Read -bor $Write   # 6 (Read + Write)
```

---

## 6. Special Operators

### Range Operator

```powershell
# Numeric range
1..10
10..1               # Reverse
1..100 | Measure-Object

# Character range
"A".."Z"
"a".."z"
"1".."9"
```

### Subexpression Operator

```powershell
# $( ) - Command subexpression
"Today is $(Get-Date)"
"The user is $env:USERNAME"

# @( ) - Array subexpression
@(1, 2, 3)
@($result1, $result2)
```

### Grouping Operator

```powershell
# ( ) - Changes precedence
(1 + 2) * 3         # 9
1 + 2 * 3           # 7

# Grouping for complex expressions
($a -gt 0) -and ($b -lt 10)
```

### Call Operator

```powershell
# & - Invoke string as command
$command = "Get-Process"
& $command

# Invoke script
& "C:\Scripts\myscript.ps1"

# . - Dot-sourcing
. ".\functions.ps1"
```

### Cast Operator

```powershell
# [type] - Cast to type
[int]"42"
[string]123
[datetime]"2024-01-01"
[bool]1
[array]42
```

### Comma Operator

```powershell
# , - Create array
1, 2, 3
, 1    # Single-element array
```

### Type Operators

```powershell
# -is - Test type
"text" -is [string]      # $true
"text" -is [int]        # $false
42 -is [int]            # $true

# -isnot - Not of type
"text" -isnot [int]     # $true

# -as - Convert type (returns $null on failure)
"42" -as [int]          # 42
"abc" -as [int]         # $null
```

### Member Access

```powershell
# . - Access members
$date = Get-Date
$date.Year
$date.AddDays(7)

# :: - Static member access
[Math]::Pi
[Math]::Max(1, 2)
[Environment]::MachineName
```

---

## 7. Operator Precedence

### Precedence Table (Highest to Lowest)

| Precedence | Operators |
|------------|-----------|
| 1 | `()` - Grouping |
| 2 | `,` - Comma (array) |
| 3 | `.`, `::` - Member access |
| 4 | `()` - Subexpression |
| 5 | `-bnot` - Bitwise NOT |
| 6 | `-not` or `!` - Logical NOT |
| 7 | `-band` - Bitwise AND |
| 8 | `-bor`, `-bxor` - Bitwise OR/XOR |
| 9 | `-split`, `-join` - String operators |
| 10 | `-like`, `-match`, etc. - Comparison |
| 11 | `-in`, `-contains` - Containment |
| 12 | `-eq`, `-ne`, etc. - Equality |
| 13 | `-band` - Comparison (less precedence) |
| 14 | `-shl`, `-shr` - Shift |
| 15 | `-bor`, etc. - Bitwise |
| 16 | `-band` - Bitwise |
| 17 | `-or`, `-xor` - Logical |
| 18 | `-and` - Logical |
| 19 | `-not`, `!` - Logical |
| 20 | `-band` - Range |
| 21 | `..` - Range |
| 22 | `-f` - Format |
| 23 | `=`, `+=`, etc. - Assignment |
| 24 | `,` - Pipeline separator |

### Examples

```powershell
# Without grouping
2 + 3 * 4         # 14 (multiplication first)
(2 + 3) * 4       # 20 (grouping first)

# Complex expression
2 + 3 * 4 - 6 / 2    # 2 + 12 - 3 = 11

# Logical precedence
$true -or $true -and $false
# Evaluated as:
$true -or ($true -and $false)    # $true -or $false = $true
```

---

## Module Summary

### Key Takeaways

1. **Arithmetic operators** perform math operations
2. **Comparison operators** compare values
3. **Logical operators** combine boolean expressions
4. **String operators** manipulate text
5. **Bitwise operators** work on binary representations
6. **Operator precedence** determines evaluation order

### Operator Quick Reference

| Category | Operators |
|----------|-----------|
| Arithmetic | `+`, `-`, `*`, `/`, `%` |
| Assignment | `=`, `+=`, `-=`, `*=`, `/=`, `%=` |
| Comparison | `-eq`, `-ne`, `-gt`, `-lt`, `-ge`, `-le` |
| String | `-like`, `-match`, `-replace`, `-split`, `-join` |
| Logical | `-and`, `-or`, `-not`, `-xor` |
| Bitwise | `-band`, `-bor`, `-bxor`, `-shl`, `-shr` |
| Type | `-is`, `-isnot`, `-as` |

---

## Exercises

### Exercise 1: Arithmetic
```powershell
# Calculate:
# 1. 15 + 27
# 2. 100 - 37
# 3. 7 * 8
# 4. 144 / 12
# 5. 17 % 5
```

### Exercise 2: Comparisons
```powershell
# Test and predict results:
# 1. 10 -gt 5 -and 3 -lt 4
# 2. "abc" -eq "ABC" -or "abc" -eq "abc"
# 3. 5 -in 1, 2, 3, 4, 5
# 4. "test.txt" -like "*.txt"
```

### Exercise 3: String Operations
```powershell
$email = "user@example.com"

# 1. Extract username (before @)
# 2. Extract domain (after @)
# 3. Replace .com with .org
# 4. Check if contains "admin"
```

### Exercise 4: Complex Conditions
Write conditions for:
1. Age between 18 and 65
2. User is admin OR manager
3. Password has at least 8 chars AND contains number

### Exercise 5: Bitwise
```powershell
# Calculate:
# 1. 12 -band 10
# 2. 12 -bor 10
# 3. 8 -shl 2
# 4. 32 -shr 1
```

### Exercise 6: Format Strings
```powershell
# Format:
# 1. Number 42 with 5 digits (00042)
# 2. Date with format yyyy/MM/dd
# 3. Currency with $ symbol
```

---

## Additional Resources

### Official Documentation
- [about_Operators](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_operators)

### Previous Module
[Module 4: Variables and Data Types](../04-variables-data-types/README.md)

### Next Module
[Module 6: Arrays and Hashtables](../06-arrays-hashtables/README.md)
