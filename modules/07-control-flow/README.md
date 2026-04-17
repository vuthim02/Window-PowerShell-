# Module 7: Control Flow and Loops

## Learning Objectives
By the end of this module, you will:
- Use if/elseif/else statements
- Work with switch statements
- Implement for loops
- Use ForEach-Object and ForEach method
- Work with while and do-while loops
- Use break and continue
- Handle pipeline loops

## Table of Contents
1. [Conditional Statements](#1-conditional-statements)
2. [If Statements](#2-if-statements)
3. [Switch Statements](#3-switch-statements)
4. [For Loops](#4-for-loops)
5. [ForEach Loops](#5-foreach-loops)
6. [While Loops](#6-while-loops)
7. [Loop Control](#7-loop-control)
8. [Exercises](#exercises)

---

## 1. Conditional Statements

### What are Conditionals?

Conditional statements execute code based on whether a condition evaluates to `$true` or `$false`.

### PowerShell Booleans

```powershell
# Boolean values
$true
$false

# From comparisons
10 -gt 5        # $true
"abc" -eq "def" # $false

# From cmdlets
Test-Path C:\file.txt    # $true or $false
Get-Process notepad      # Object or $null
```

### Truthiness

PowerShell evaluates various values as true/false:

```powershell
# Truthy values
$true           # $true
1               # $true (non-zero number)
"text"          # $true (non-empty string)
@(1, 2)         # $true (non-empty array)
@{a=1}          # $true (non-empty hashtable)

# Falsy values
$false          # $false
0               # $false
""              # $false (empty string)
$null           # $false
@( )            # $false (empty array)
```

### Comparison Operators

```powershell
# Remember these from Module 5
-eq      # Equal
-ne      # Not equal
-gt      # Greater than
-lt      # Less than
-ge      # Greater or equal
-le      # Less or equal
-like    # Wildcard match
-match   # Regex match
-contains   # Array contains
-in      # Value in array
```

---

## 2. If Statements

### Basic If Statement

```powershell
if (condition) {
    # Code runs if condition is $true
}
```

**Example:**
```powershell
$age = 18

if ($age -ge 18) {
    Write-Host "You are an adult"
}
```

### If-Else Statement

```powershell
if (condition) {
    # Runs if $true
}
else {
    # Runs if $false
}
```

**Example:**
```powershell
$age = 15

if ($age -ge 18) {
    Write-Host "You are an adult"
}
else {
    Write-Host "You are a minor"
}
```

### If-ElseIf-Else Statement

```powershell
if (condition1) {
    # Runs if condition1 is $true
}
elseif (condition2) {
    # Runs if condition1 is $false AND condition2 is $true
}
else {
    # Runs if all conditions are $false
}
```

**Example:**
```powershell
$score = 75

if ($score -ge 90) {
    Write-Host "Grade: A"
}
elseif ($score -ge 80) {
    Write-Host "Grade: B"
}
elseif ($score -ge 70) {
    Write-Host "Grade: C"
}
elseif ($score -ge 60) {
    Write-Host "Grade: D"
}
else {
    Write-Host "Grade: F"
}
```

### Nested If Statements

```powershell
$age = 25
$hasLicense = $true

if ($age -ge 18) {
    if ($hasLicense) {
        Write-Host "Can drive"
    }
    else {
        Write-Host "Need a license"
    }
}
else {
    Write-Host "Too young"
}
```

### Simplifying Nested Conditions

```powershell
# Instead of nested if
if ($age -ge 18 -and $hasLicense) {
    Write-Host "Can drive"
}

# With parentheses for clarity
if (($age -ge 18) -and ($hasLicense)) {
    Write-Host "Can drive"
}
```

### Single-Line If

For simple conditions:

```powershell
if ($isValid) { Do-Something }

# With else
if ($isValid) { Do-This } else { Do-That }
```

### Ternary Operator (PowerShell 7+)

```powershell
# Syntax: (condition) ? true-value : false-value
$status = ($age -ge 18) ? "Adult" : "Minor"
```

### Common Patterns

#### Check if Value Exists

```powershell
$result = Get-Process -Name notepad -ErrorAction SilentlyContinue

if ($null -ne $result) {
    Write-Host "Process exists"
}
else {
    Write-Host "Process not found"
}
```

#### Check File Exists

```powershell
if (Test-Path C:\file.txt) {
    Get-Content C:\file.txt
}
else {
    Write-Host "File not found"
}
```

#### Check Multiple Conditions

```powershell
if ($isLoggedIn -and ($isAdmin -or $isEditor)) {
    # Allow access
}
```

---

## 3. Switch Statements

### Basic Switch Statement

```powershell
switch (value) {
    value1 { action1 }
    value2 { action2 }
    value3 { action3 }
    default { default_action }
}
```

**Example:**
```powershell
$grade = "B"

switch ($grade) {
    "A" { Write-Host "Excellent!" }
    "B" { Write-Host "Good job!" }
    "C" { Write-Host "Average" }
    "D" { Write-Host "Needs improvement" }
    "F" { Write-Host "Failed" }
    default { Write-Host "Invalid grade" }
}
```

### Switch with Multiple Values

```powershell
$day = "Saturday"

switch ($day) {
    "Saturday" { Write-Host "Weekend!" }
    "Sunday" { Write-Host "Weekend!" }
    "Monday" { Write-Host "Start of work week" }
    default { Write-Host "Regular weekday" }
}
```

### Fall-Through Behavior

PowerShell automatically falls through to next case if no action:

```powershell
$number = 2

switch ($number) {
    1 { "One" }
    2 { "Two" }
    3 { "Three" }
}
# Output: "Two"
```

### Explicit Fall-Through

```powershell
$number = 2

switch ($number) {
    1 { "One"; break }
    2 { "Two" }  # No break, falls through
    3 { "Three"; break }
}
# Output: Two, Three
```

### Using -Wildcard

```powershell
$filename = "report.txt"

switch -Wildcard ($filename) {
    "*.txt" { "Text file" }
    "*.pdf" { "PDF document" }
    "*.doc*" { "Word document" }
    "*" { "Unknown type" }
}
```

### Using -Regex

```powershell
$email = "user@example.com"

switch -Regex ($email) {
    "^[a-z]+@[a-z]+\.[a-z]+$" {
        Write-Host "Simple email format"
    }
    "@gmail\.com$" {
        Write-Host "Gmail address"
    }
    "@(outlook|hotmail)\.com$" {
        Write-Host "Microsoft email"
    }
    default {
        Write-Host "Other email format"
    }
}
```

### Using -CaseSensitive

```powershell
switch -CaseSensitive ("ABC") {
    "abc" { "lowercase" }
    "ABC" { "UPPERCASE" }
    "abc" { "mixed" }
}
# Output: UPPERCASE
```

### Array in Switch

```powershell
$colors = "Red", "Blue", "Green"

switch ($colors) {
    "Red" { Write-Host "Found Red" }
    "Blue" { Write-Host "Found Blue" }
    "Green" { Write-Host "Found Green" }
}
```

### Advanced Switch Patterns

#### Returning Values

```powershell
$result = switch ($grade) {
    "A" { 4.0 }
    "B" { 3.0 }
    "C" { 2.0 }
    "D" { 1.0 }
    default { 0.0 }
}
```

#### Pipeline Switch

```powershell
1..5 | ForEach-Object {
    switch ($_) {
        { $_ % 2 -eq 0 } { "Even: $_" }
        default { "Odd: $_" }
    }
}
```

---

## 4. For Loops

### Basic For Loop

```powershell
for (initialization; condition; increment) {
    # code
}
```

**Example:**
```powershell
for ($i = 0; $i -lt 5; $i++) {
    Write-Host "Iteration $i"
}
```

### For Loop Breakdown

```powershell
# initialization: $i = 0
# condition: $i -lt 5
# increment: $i++

for (
    $i = 0;      # Start at 0
    $i -lt 5;    # Continue while less than 5
    $i++         # Increment by 1 each iteration
) {
    Write-Host $i
}
```

### Common Patterns

#### Loop N Times

```powershell
for ($i = 0; $i -lt 10; $i++) {
    Write-Host "Count: $i"
}
```

#### Loop Through Array

```powershell
$colors = "Red", "Green", "Blue"

for ($i = 0; $i -lt $colors.Count; $i++) {
    Write-Host "$i : $($colors[$i])"
}
```

#### Loop with Step

```powershell
# Even numbers 0 to 10
for ($i = 0; $i -le 10; $i += 2) {
    Write-Host $i
}

# Countdown
for ($i = 5; $i -gt 0; $i--) {
    Write-Host "Launch in $i..."
}
```

#### Nested For Loops

```powershell
# Multiplication table
for ($i = 1; $i -le 5; $i++) {
    $row = @()
    for ($j = 1; $j -le 5; $j++) {
        $row += $i * $j
    }
    $row -join "`t"
}
```

### Infinite Loop

```powershell
for (;;) {
    # This runs forever
    # Use break to exit
    if ($shouldStop) { break }
}
```

---

## 5. ForEach Loops

### ForEach-Object (Pipeline)

```powershell
1..5 | ForEach-Object {
    Write-Host "Number: $_"
}
```

**Aliases:**
```powershell
1..5 | ForEach-Object { }  # Full name
1..5 | % { }                # % alias
1..5 | foreach { }         # foreach alias
```

### ForEach-Object with Multiple Statements

```powershell
1..5 | ForEach-Object {
    $num = $_
    $square = $num * $num
    Write-Host "$num squared is $square"
}
```

### Accessing Index in Pipeline

```powershell
1..5 | ForEach-Object -Begin {
    $index = 0
} -Process {
    Write-Host "Item $index : $_"
    $index++
}
```

### ForEach Method

PowerShell 4.0+ has a `.ForEach()` method:

```powershell
(1..5).ForEach({ $_ * 2 })

# Or without script block for single method
(1..5).ForEach('GetType')
```

### Comparison: Pipeline vs Method

```powershell
# Pipeline ForEach-Object
$results = $items | ForEach-Object { $_.Name }

# Method ForEach
$results = $items.ForEach({ $_.Name })

# Method is slightly faster for large collections
```

### ForEach Loop Statement

```powershell
foreach ($item in $collection) {
    Write-Host $item
}
```

**Note:** This is different from ForEach-Object!

| Feature | ForEach-Object | foreach statement |
|---------|---------------|------------------|
| Type | Cmdlet | Language construct |
| Used in | Pipeline | Standalone |
| Speed | Moderate | Fast |
| Memory | Streaming | Loads all first |

### ForEach with Arrays

```powershell
$colors = "Red", "Green", "Blue", "Yellow"

foreach ($color in $colors) {
    Write-Host "Color: $color"
}
```

### ForEach with Hashtable

```powershell
$config = @{
    Server = "localhost"
    Port = 8080
    Database = "mydb"
}

foreach ($key in $config.Keys) {
    Write-Host "$key = $($config[$key])"
}
```

### ForEach with Files

```powershell
$files = Get-ChildItem -Path C:\Windows\System32 -Filter "*.exe"

foreach ($file in $files | Select-Object -First 5) {
    Write-Host "$($file.Name) - $($file.Length) bytes"
}
```

---

## 6. While Loops

### Basic While Loop

```powershell
while (condition) {
    # code
}
```

**Example:**
```powershell
$i = 0
while ($i -lt 5) {
    Write-Host $i
    $i++
}
```

### While Loop Execution

1. Evaluate condition
2. If $true, execute block and go to step 1
3. If $false, exit loop

### Do-While Loop

Executes at least once:

```powershell
$i = 0
do {
    Write-Host $i
    $i++
} while ($i -lt 5)
```

### Do-Until Loop

Executes until condition is true:

```powershell
$i = 0
do {
    Write-Host $i
    $i++
} until ($i -ge 5)
```

### While vs Do-While

```powershell
# While: condition checked first
$i = 10
while ($i -lt 5) {
    Write-Host $i  # Never executes
}

# Do-While: condition checked after
$i = 10
do {
    Write-Host $i  # Executes once
} while ($i -lt 5)
```

### Common While Patterns

#### Read Until Done

```powershell
$input = ""
while ($input -ne "quit") {
    $input = Read-Host "Enter command (quit to exit)"
    Write-Host "You entered: $input"
}
```

#### Process Until Condition

```powershell
$remaining = 10
while ($remaining -gt 0) {
    Write-Host "Time remaining: $remaining"
    Start-Sleep -Seconds 1
    $remaining--
}
Write-Host "Done!"
```

### Infinite While Loop

```powershell
while ($true) {
    # Your code
    if ($shouldExit) { break }
}
```

---

## 7. Loop Control

### Break Statement

Exits the loop immediately:

```powershell
# Find first match
foreach ($num in 1..100) {
    if ($num -eq 42) {
        Write-Host "Found at position $num"
        break  # Exit loop
    }
}
```

### Break with Nested Loops

```powershell
outer:
foreach ($i in 1..5) {
    foreach ($j in 1..5) {
        if ($i -eq 3 -and $j -eq 3) {
            break outer  # Exit both loops
        }
        Write-Host "$i, $j"
    }
}
```

### Continue Statement

Skips to next iteration:

```powershell
# Skip even numbers
foreach ($num in 1..10) {
    if ($num % 2 -eq 0) {
        continue  # Skip rest of loop
    }
    Write-Host "Odd: $num"
}
```

### Break/Continue in While Loops

```powershell
# Break example
$i = 0
while ($true) {
    if ($i -ge 5) { break }
    Write-Host $i
    $i++
}

# Continue example
$i = 0
while ($i -lt 10) {
    $i++
    if ($i % 2 -eq 0) { continue }
    Write-Host "Odd: $i"
}
```

### Break/Continue in Pipeline

```powershell
# Using break with ForEach-Object
1..10 | ForEach-Object {
    if ($_ -eq 5) { break }  # Use 'return' instead for pipeline
    $_
}

# Use return to break out early
1..10 | ForEach-Object {
    if ($_ -eq 5) { return }
    $_
}
```

### Return in Pipeline

```powershell
# Return exits the scriptblock
1..10 | ForEach-Object {
    if ($_ -eq 5) { return }  # Skip 5 and continue
    $_
}
```

### Labeled Statements

```powershell
# Label syntax: name:
# Used with break/continue

outerLoop:
foreach ($i in 1..3) {
    foreach ($j in 1..3) {
        if ($i -eq 2 -and $j -eq 2) {
            break outerLoop
        }
        Write-Host "$i, $j"
    }
}
```

---

## Module Summary

### Key Takeaways

1. **If statements** handle binary conditions
2. **Switch statements** handle multiple conditions efficiently
3. **For loops** are best for counting iterations
4. **ForEach** is best for collections
5. **While** loops check condition before execution
6. **Break** exits loops; **Continue** skips iterations

### Syntax Quick Reference

```powershell
# If-ElseIf-Else
if (cond) { } elseif (cond) { } else { }

# Switch
switch (value) { pattern { } default { } }

# For
for ($i=0; $i -lt 10; $i++) { }

# ForEach-Object
$items | ForEach-Object { $_ }

# foreach
foreach ($item in $items) { }

# While
while (cond) { }

# Do-While
do { } while (cond)

# Do-Until
do { } until (cond)
```

---

## Exercises

### Exercise 1: Grade Calculator
```powershell
# Write a script that:
# 1. Takes a score (0-100)
# 2. Outputs A (90+), B (80-89), C (70-79), D (60-69), F (<60)
# 3. Use if/elseif/else
# 4. Convert to switch
```

### Exercise 2: FizzBuzz
```powershell
# For numbers 1-30:
# - Output "Fizz" if divisible by 3
# - Output "Buzz" if divisible by 5
# - Output "FizzBuzz" if divisible by both
# - Output the number otherwise
```

### Exercise 3: Array Sum
```powershell
# Calculate sum of array
$nums = 1, 5, 10, 15, 20

# Using foreach
# Using ForEach-Object
# Using Measure-Object
```

### Exercise 4: Even/Odd Counter
```powershell
# Count evens and odds in 1-100
# Output: "Even: X, Odd: Y"
```

### Exercise 5: Menu System
```powershell
# Create a menu loop that:
# 1. Shows options (1, 2, 3, 4)
# 2. Takes user input
# 3. Performs action based on choice
# 4. Exits on "q"
```

### Exercise 6: Find First Match
```powershell
# Find the first process using more than 100MB memory
# Use break to stop early
```

### Exercise 7: Nested Loops
```powershell
# Create a pattern:
# *
# **
# ***
# ****
# *****
# Use nested loops
```

---

## Additional Resources

### Official Documentation
- [about_If](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_if)
- [about_Switch](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_switch)
- [about_ForEach](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_foreach)
- [about_For](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_for)
- [about_While](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_while)

### Previous Module
[Module 6: Arrays and Hashtables](../06-arrays-hashtables/README.md)

### Next Module
[Module 8: Functions and Scripts](../08-functions-scripts/README.md)
