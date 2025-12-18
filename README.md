.SYNOPSIS

Retrieve members of a specified Active Directory group and export to CSV.

.DESCRIPTION

This script retrieves all members of a specified Active Directory group and exports the details to a CSV file.
The output includes the SamAccountName, Name, and PasswordLastSet properties of each member.

.PARAMETER adGroup

The Active Directory group whose members are to be retrieved. This parameter is mandatory.

.EXAMPLE

ADgroupMembers.ps1 "YourADGroupName"
