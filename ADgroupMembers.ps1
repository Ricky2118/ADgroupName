<#
.SYNOPSIS
Retrieve members of a specified Active Directory group and export to CSV.

.DESCRIPTION
This script retrieves all members of a specified Active Directory group and exports the details to a CSV file.
The output includes the SamAccountName, Name, and PasswordLastSet properties of each member.

.PARAMETER adGroup
The Active Directory group whose members are to be retrieved. This parameter is mandatory.

.EXAMPLE
ADgroupMembers.ps1 "YourADGroupName"
#>

param(
    [Parameter(Mandatory=$true)]
    [Microsoft.ActiveDirectory.Management.ADGroup]$adGroup # Active Directory Group
)

# Get members of the specified Active Directory group.
$adGroup | ForEach-Object{                              
    Get-ADGroupMember -Identity $adGroup | Select-Object SamAccountName, Name, PasswordLastSet
} | Format-Table -AutoSize

# Generate Output File Name.
$timestamp = (Get-Date -Format "yyyyMMDD_HHMMSS") # Find date for file name
$csvFile = "$($adGroup)_Members_$timestamp.csv"

# Export to CSV file.
$adGroup | Export-Csv -Path $csvFile -NoTypeInformation -Encoding UTF8 

Write-Host "The CSV file saved to: $csvFile" -ForegroundColor Green