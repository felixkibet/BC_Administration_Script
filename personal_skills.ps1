# Check the current execution policy
Write-Output "Current Execution Policy:"
Get-ExecutionPolicy

# Temporarily set execution policy to Bypass for this session
Write-Output "Temporarily setting Execution Policy to Bypass for this session..."
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

# Define the path to the navadmintool.ps1 script
$NavAdminToolPath = "C:\Program Files\Microsoft Dynamics 365 Business Central\220\Service\navadmintool.ps1"

Write-Output "Importing navadmintool.ps1..."
Import-Module -Name $NavAdminToolPath

# List all available cmdlets related to NAV
Write-Output "Listing all available cmdlets related to NAV:"
Get-Command *NAV*

Restart-NAVServerInstance -ServerInstance BC220

# Stop the service if it's stuck
Stop-NAVServerInstance -ServerInstance BC220 -Force

# Check current database settings
Get-NAVServerConfiguration -ServerInstance BC220 | 
    Where-Object {$_.KeyName -in @("DatabaseServer","DatabaseInstance","DatabaseName")}


# Reset to single-tenant mode first (to get it running)
Set-NAVServerConfiguration -ServerInstance BC220 -KeyName "Multitenant" -KeyValue "false"

# Ensure database name is correct
Set-NAVServerConfiguration -ServerInstance BC220 -KeyName "DatabaseName" -KeyValue "Demo Database BC (22-0)"

# Start the service
Start-NAVServerInstance -ServerInstance BC220

# View the navsettings.json file
Get-Content navsettings.json


#Mount the default tenant
Mount-NAVTenant -ServerInstance BC220 -Id default -DatabaseName "Demo Database BC (22-0)" -DatabaseServer "localhost"

# Check existing tenants
Get-NAVTenant -ServerInstance BC220

Get-NAVServerInstance BC220 | Select-Object Port



=================================================================================
# Get all details about the server instance
Get-NAVServerInstance BC220 | Format-List *

# Check if the service is actually running
Get-Service -Name *BC220* | Select-Object Name, Status, StartType

# Check the actual configuration file
Get-Content "C:\Program Files\Microsoft Dynamics 365 Business Central\220\Service\instances\BC220\CustomSettings.config" | Select-String "Port"


# See if anything is already using port 80
netstat -ano | findstr :80


# Stop the service
Stop-NAVServerInstance -ServerInstance BC220 -Force

# Set default tenant
Set-NAVServerConfiguration -ServerInstance BC220 -KeyName "DefaultTenant" -KeyValue "default"

# Restart the service
Start-NAVServerInstance -ServerInstance BC220

# Restart IIS to apply changes
iisreset




CEREALS\BMUKOLWE
SELECT * FROM [User] WHERE [User Name] = 'CEREALS\FKIBET' OR [User Name] = 'CEREALS\PKABUGI' OR [User Name] = 'CEREALS\BMUKOLWE'









# Check your server configuration
Get-NAVServerConfiguration -ServerInstance BC220 | 
    Where-Object {$_.KeyName -in @("DeveloperServicesPort", "DeveloperServicesEnabled", "ClientServicesPort")}


# Stop the service
Stop-NAVServerInstance -ServerInstance BC220 -Force

# Enable developer services (if not already)
Set-NAVServerConfiguration -ServerInstance BC220 -KeyName "DeveloperServicesEnabled" -KeyValue "true"

# Set developer services port to match what clients expect
Set-NAVServerConfiguration -ServerInstance BC220 -KeyName "DeveloperServicesPort" -KeyValue "7049"

# Start the service
Start-NAVServerInstance -ServerInstance BC220


Get-NAVServerConfiguration
