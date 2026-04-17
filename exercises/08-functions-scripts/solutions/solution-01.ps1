# Solution: Functions
Write-Host "=== Solution: Functions ===" -ForegroundColor Green
function Get-Greeting { param([string]$Name = "World") "Hello, $Name!" }
Write-Host (Get-Greeting)
Write-Host (Get-Greeting -Name "PowerShell")
function Add-Numbers { param([int]$A, [int]$B) return $A + $B }
$result = Add-Numbers -A 5 -B 3
Write-Host "5 + 3 = $result"
Write-Host "`nSolution complete!" -ForegroundColor Green