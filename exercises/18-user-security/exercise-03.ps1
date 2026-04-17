# Exercise 03: Secure Strings
# Module 18: User Management and Security

Write-Host "=== Exercise 3: Secure Strings ===" -ForegroundColor Cyan

# Create secure string
$secure = ConvertTo-SecureString "MyPassword123" -AsPlainText -Force
$secure.GetType().Name

# Convert back (needs credential)
# $bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
# $plain = [Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr)
# [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)

Write-Host "`nNote: Use credentials for secure operations" -ForegroundColor Yellow

Write-Host "`nExercise complete!" -ForegroundColor Green