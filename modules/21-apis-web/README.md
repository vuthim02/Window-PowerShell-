# Module 21: Working with APIs and Web

## Learning Objectives
By the end of this module, you will:
- Use Invoke-RestMethod and Invoke-WebRequest
- Work with REST APIs
- Handle authentication
- Parse JSON/XML responses
- Build API clients
- Work with Microsoft Graph

## Table of Contents
1. [Web Request Basics](#1-web-request-basics)
2. [Invoke-RestMethod](#2-invoke-restmethod)
3. [Invoke-WebRequest](#3-invoke-webrequest)
4. [Authentication](#4-authentication)
5. [Working with APIs](#5-working-with-apis)
6. [Microsoft Graph](#6-microsoft-graph)
7. [Practical Examples](#7-practical-examples)
8. [Exercises](#exercises)

---

## 1. Web Request Basics

### Invoke-RestMethod vs Invoke-WebRequest

| Cmdlet | Use Case |
|--------|----------|
| Invoke-RestMethod | Automatically parses response (JSON/XML) |
| Invoke-WebRequest | Returns full response object for inspection |

### Simple GET Request

```powershell
# Invoke-RestMethod - auto-parses JSON
$result = Invoke-RestMethod -Uri "https://api.example.com/data"
$result

# Invoke-WebRequest - returns response object
$response = Invoke-WebRequest -Uri "https://api.example.com/data"
$response.StatusCode
$response.Headers
$response.Content
```

### HTTP Methods

| Method | Purpose |
|--------|---------|
| GET | Retrieve data |
| POST | Create data |
| PUT | Update/replace data |
| PATCH | Partial update |
| DELETE | Remove data |

---

## 2. Invoke-RestMethod

### Basic Usage

```powershell
# GET request
$api = Invoke-RestMethod -Uri "https://jsonplaceholder.typicode.com/posts/1"
$api.title
$api.body

# With query parameters
$params = @{
    userId = 1
}
$posts = Invoke-RestMethod -Uri "https://jsonplaceholder.typicode.com/posts?userId=1"
$posts | Select-Object -First 5
```

### Headers and Content-Type

```powershell
# Set headers
$headers = @{
    "Accept" = "application/json"
    "Authorization" = "Bearer $token"
}

Invoke-RestMethod -Uri $url -Headers $headers

# POST with JSON body
$body = @{
    title = "New Post"
    body = "Content here"
    userId = 1
} | ConvertTo-Json

Invoke-RestMethod -Uri "https://api.example.com/posts" `
    -Method POST `
    -Body $body `
    -ContentType "application/json"
```

### Error Handling

```powershell
try {
    $result = Invoke-RestMethod -Uri "https://api.example.com/data" -ErrorAction Stop
}
catch {
    Write-Host "Error: $($_.Exception.Message)"
    if ($_.Exception.Response) {
        $statusCode = [int]$_.Exception.Response.StatusCode
        Write-Host "Status Code: $statusCode"
    }
}
```

---

## 3. Invoke-WebRequest

### Response Object

```powershell
$response = Invoke-WebRequest -Uri "https://api.example.com"

# Status information
$response.StatusCode          # 200
$response.StatusDescription   # "OK"

# Headers
$response.Headers
$response.Headers["Content-Type"]

# Content
$response.Content             # Raw content
$response.RawContent          # Headers + content

# Links (from headers)
$response.Links
```

### Downloading Files

```powershell
# Download file
Invoke-WebRequest -Uri "https://example.com/file.zip" -OutFile "C:\Downloads\file.zip"

# With progress bar
$ProgressPreference = 'Continue'
Invoke-WebRequest -Uri "https://example.com/largefile.zip" -OutFile "C:\Downloads\file.zip"

# Resume download (if supported)
# Use Range header
$headers = @{
    Range = "bytes=1024000-"
}
Invoke-WebRequest -Uri "https://example.com/file.zip" `
    -Headers $headers `
    -OutFile "C:\Downloads\file.zip"
```

### Form Data

```powershell
# Submit form
$form = @{
    username = "user"
    password = "pass"
}

Invoke-WebRequest -Uri "https://example.com/login" `
    -Method POST `
    -Body $form `
    -ContentType "application/x-www-form-urlencoded"
```

---

## 4. Authentication

### Basic Authentication

```powershell
# Basic auth (username:password base64 encoded)
$creds = Get-Credential
$user = "username"
$pass = "password" | ConvertTo-SecureString -AsPlainText -Force
$pair = "${user}:${pass}"
$encoded = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes($pair))

$headers = @{
    "Authorization" = "Basic $encoded"
}

Invoke-RestMethod -Uri $url -Headers $headers
```

### API Key Authentication

```powershell
# Header authentication
$headers = @{
    "X-API-Key" = "your-api-key"
}

Invoke-RestMethod -Uri $url -Headers $headers

# Query parameter
Invoke-RestMethod -Uri "https://api.example.com?api_key=your-key"
```

### Bearer Token (OAuth)

```powershell
# Get access token
$body = @{
    grant_type = "client_credentials"
    client_id = "your-client-id"
    client_secret = "your-client-secret"
}

$tokenResponse = Invoke-RestMethod -Uri "https://auth.example.com/token" `
    -Method POST `
    -Body $body

$accessToken = $tokenResponse.access_token

# Use token
$headers = @{
    "Authorization" = "Bearer $accessToken"
}

Invoke-RestMethod -Uri "https://api.example.com/data" -Headers $headers
```

### Certificate Authentication

```powershell
# Client certificate
$cert = Get-PfxCertificate -FilePath "C:\certs\client.pfx"

Invoke-RestMethod -Uri $url -Certificate $cert

# Certificate with password
$cert = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2(
    "C:\certs\client.pfx",
    "password"
)
```

---

## 5. Working with APIs

### REST API Pattern

```powershell
# Base API wrapper function
function Invoke-MyAPI {
    param(
        [Parameter(Mandatory)]
        [string]$Endpoint,
        
        [ValidateSet('GET', 'POST', 'PUT', 'DELETE')]
        [string]$Method = 'GET',
        
        $Body = $null,
        
        [hashtable]$Headers = @{}
    )
    
    $baseUrl = "https://api.example.com"
    $url = "$baseUrl$Endpoint"
    
    $params = @{
        Uri = $url
        Method = $Method
        Headers = $Headers
    }
    
    if ($Body) {
        $params['Body'] = $Body | ConvertTo-Json
        $params['ContentType'] = 'application/json'
    }
    
    Invoke-RestMethod @params
}

# Usage
$Headers = @{ Authorization = "Bearer $token" }
Invoke-MyAPI -Endpoint "/users" -Headers $Headers
```

### Rate Limiting

```powershell
# Check rate limit headers
$response = Invoke-WebRequest -Uri "https://api.example.com"
$rateLimit = $response.Headers["X-RateLimit-Limit"]
$rateRemaining = $response.Headers["X-RateLimit-Remaining"]

# Implement backoff
function Invoke-WithRetry {
    param(
        [scriptblock]$ScriptBlock,
        [int]$MaxRetries = 3,
        [int]$DelaySeconds = 1
    )
    
    $attempt = 0
    while ($attempt -lt $MaxRetries) {
        try {
            return & $ScriptBlock
        }
        catch {
            $attempt++
            if ($attempt -ge $MaxRetries) {
                throw
            }
            Start-Sleep -Seconds ($DelaySeconds * $attempt)
        }
    }
}
```

### Pagination

```powershell
# Handle pagination
function Get-AllUsers {
    $allUsers = @()
    $page = 1
    $perPage = 100
    
    do {
        $response = Invoke-RestMethod -Uri "https://api.example.com/users?page=$page&per_page=$perPage"
        $allUsers += $response.data
        $page++
    } while ($response.hasMore)
    
    return $allUsers
}
```

---

## 6. Microsoft Graph

### Getting Started

```powershell
# Install Microsoft Graph module
Install-Module Microsoft.Graph -Scope CurrentUser

# Connect to Graph
Connect-MgGraph -Scopes "User.Read.All", "Group.Read.All"

# Check connection
Get-MgContext
```

### Common Operations

```powershell
# Get current user
Get-MgUser -UserId "me"

# List users
Get-MgUser -Top 10 | Select-Object DisplayName, Mail

# Get user by ID
Get-MgUser -UserId "user-id"

# List groups
Get-MgGroup -All | Select-Object DisplayName, Description

# List group members
Get-MgGroupMember -GroupId "group-id"

# Get messages (requires Mail.Read)
Get-MgUserMessage -UserId "me" -Top 10
```

### Graph API Examples

```powershell
# Search users
Get-MgUser -Search @{Q = "John"} -ConsistencyLevel eventual

# Filter users
Get-MgUser -Filter "department eq 'IT'" -ConsistencyLevel eventual

# Create user
$params = @{
    accountEnabled = $true
    displayName = "New User"
    mailNickname = "newuser"
    userPrincipalName = "newuser@contoso.com"
    passwordProfile = @{
        forceChangePasswordNextSignIn = $true
        password = "P@ssword123!"
    }
}
New-MgUser -BodyParameter $params

# Update user
Update-MgUser -UserId "user-id" -BodyParameter @{ displayName = "Updated Name" }

# Delete user
Remove-MgUser -UserId "user-id"
```

### Graph HTTP Requests

```powershell
# Direct HTTP calls to Graph
$headers = @{
    "Authorization" = "Bearer $accessToken"
}

# GET request
Invoke-MgGraphRequest -Method GET -Uri "https://graph.microsoft.com/v1.0/users"

# POST request
Invoke-MgGraphRequest -Method POST -Uri "https://graph.microsoft.com/v1.0/users" -Body ($body | ConvertTo-Json)
```

---

## 7. Practical Examples

### Weather API

```powershell
function Get-Weather {
    param(
        [string]$City = "New York",
        [string]$ApiKey = "your-api-key"
    )
    
    $url = "https://api.openweathermap.org/data/2.5/weather?q=$City&appid=$ApiKey&units=metric"
    
    try {
        $weather = Invoke-RestMethod -Uri $url -ErrorAction Stop
        
        [PSCustomObject]@{
            City = $weather.name
            Country = $weather.sys.country
            Temperature = $weather.main.temp
            FeelsLike = $weather.main.feels_like
            Humidity = $weather.main.humidity
            Description = $weather.weather[0].description
        }
    }
    catch {
        Write-Error "Failed to get weather: $($_.Exception.Message)"
    }
}

Get-Weather -City "London" -ApiKey "your-key"
```

### GitHub API

```powershell
# Get user info
function Get-GitHubUser {
    param([string]$Username)
    
    $apiUrl = "https://api.github.com/users/$Username"
    
    try {
        $user = Invoke-RestMethod -Uri $apiUrl -ErrorAction Stop
        
        [PSCustomObject]@{
            Login = $user.login
            Name = $user.name
            Company = $user.company
            Blog = $user.blog
            Location = $user.location
            PublicRepos = $user.public_repos
            Followers = $user.followers
            Following = $user.following
        }
    }
    catch {
        Write-Error "User not found: $Username"
    }
}

# Get user repositories
function Get-GitHubRepos {
    param([string]$Username)
    
    $apiUrl = "https://api.github.com/users/$Username/repos?sort=updated&per_page=10"
    
    Invoke-RestMethod -Uri $apiUrl |
        Select-Object name, description, stargazers_count, forks_count, language
}
```

### Log Analytics API

```powershell
function Submit-LogAnalytics {
    param(
        [string]$WorkspaceId,
        [string]$SharedKey,
        [array]$Logs
    )
    
    $date = Get-Date -Format "EEE, dd MMM yyyy HH:mm:ss GMT"
    
    # Build request signature
    $body = $Logs | ConvertTo-Json -Compress
    $contentLength = [System.Text.Encoding]::UTF8.GetByteCount($body)
    
    $stringToHash = "POST`n$contentLength`napplication/json`n$date`n/api/logs"
    $encodedHash = [System.Convert]::FromBase64String($SharedKey)
    $signature = [System.Security.Cryptography.HMACSHA256]::new($encodedHash).ComputeHash(
        [System.Text.Encoding]::UTF8.GetBytes($stringToHash)
    ) | ForEach-Object { $_.ToString("x2") }
    $signatureString = [System.Convert]::ToBase64String($signature)
    
    $headers = @{
        "Content-Type" = "application/json"
        "Authorization" = "SharedKey $WorkspaceId`:$signatureString"
        "Log-Type" = "CustomLog"
        "x-ms-date" = $date
    }
    
    $uri = "https://$WorkspaceId.ods.opinsights.azure.com/api/logs?api-version=2016-04-01"
    
    Invoke-RestMethod -Uri $uri -Method POST -Headers $headers -Body $body
}
```

---

## Module Summary

### Key Takeaways

1. **Invoke-RestMethod** auto-parses JSON/XML
2. **Invoke-WebRequest** gives full control over response
3. **Authentication** includes Basic, API Key, OAuth, Certificate
4. **Error handling** is essential for API calls
5. **Rate limiting** should be respected
6. **Microsoft Graph** provides unified Azure AD/Office 365 access

### Key Cmdlets

| Cmdlet | Purpose |
|--------|---------|
| `Invoke-RestMethod` | REST API calls with auto-parsing |
| `Invoke-WebRequest` | Full HTTP request control |
| `Connect-MgGraph` | Connect to Microsoft Graph |

---

## Exercises

### Exercise 1: Basic API Call
```powershell
# 1. Call JSONPlaceholder API
# 2. Parse and display posts
# 3. Handle errors
```

### Exercise 2: API Wrapper Function
```powershell
# Create wrapper function:
# 1. Base URL and auth header
# 2. GET/POST/PUT/DELETE methods
# 3. Error handling
```

### Exercise 3: GitHub Integration
```powershell
# Create script:
# 1. Get user repositories
# 2. Export to CSV
# 3. Clone top repos
```

### Exercise 4: Microsoft Graph
```powershell
# Connect to Graph:
# 1. List users
# 2. Get user details
# 3. List groups and members
```

---

## Additional Resources

### Official Documentation
- [Invoke-RestMethod](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.webinvoke-restmethod)
- [Invoke-WebRequest](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.webinvoke-webrequest)
- [Microsoft Graph](https://learn.microsoft.com/en-us/powershell/module/microsoft.graph.authentication/)

### Previous Module
[Module 20: Desired State Configuration (DSC)](../20-dsc/README.md)

### Next Module
[Module 22: Automation and Job Management](../22-automation-jobs/README.md)
