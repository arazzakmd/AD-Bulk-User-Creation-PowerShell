<#
.SYNOPSIS
    Bulk Active Directory User Creation Script from CSV

.DESCRIPTION
    This script imports user data from a CSV file and creates corresponding 
    user accounts in On-Premises Active Directory with pre-defined attributes.

.NOTES
    Domain: yourdoamin.com
    Target OU: OU=IT Department,DC=dokan-bd,DC=com
#>

# 1. Environment Configuration
$CsvPath    = "C:\ADUsers\users.csv"
$DomainName = "yourdoamin.com"
$OU         = "OU=IT Department,DC=dokan-bd,DC=com"

# 2. Set Default Complex Password
$Password   = ConvertTo-SecureString "DemoUser@2026!" -AsPlainText -Force

# 3. Main Execution Block
Write-Host "Starting Bulk AD User Creation Process..." -ForegroundColor Cyan

if (Test-Path $CsvPath) {
    $Users = Import-Csv -Path $CsvPath

    foreach ($User in $Users) {
        $UPN         = "$($User.Username)@$DomainName"
        $DisplayName = "$($User.FirstName) $($User.LastName)"
        
        # Check if user already exists
        $ExistingUser = Get-ADUser -Filter "SamAccountName -eq '$($User.Username)'" -ErrorAction SilentlyContinue

        if (-not $ExistingUser) {
            try {
                New-ADUser `
                    -Name $DisplayName `
                    -GivenName $User.FirstName `
                    -Surname $User.LastName `
                    -DisplayName $DisplayName `
                    -SamAccountName $User.Username `
                    -UserPrincipalName $UPN `
                    -EmailAddress $UPN `
                    -Department $User.Department `
                    -Title $User.Title `
                    -Path $OU `
                    -AccountPassword $Password `
                    -Enabled $true `
                    -ChangePasswordAtLogon $false

                Write-Host "[SUCCESS] Created User: $DisplayName ($UPN)" -ForegroundColor Green
            }
            catch {
                Write-Host "[ERROR] Failed to create user $DisplayName: $_" -ForegroundColor Red
            }
        } else {
            Write-Host "[SKIP] User already exists: $DisplayName ($UPN)" -ForegroundColor Yellow
        }
    }
    Write-Host "Bulk User Creation Process Completed!" -ForegroundColor Cyan
} else {
    Write-Host "[FATAL ERROR] CSV File not found at path: $CsvPath" -ForegroundColor Red
}
