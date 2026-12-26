<#
.SYNOPSIS
  Offboards one lab user: saves their groups, disables the account, removes groups, moves it, logs it.
.EXAMPLE
  .\Disable-LabUser.ps1 -SamAccountName jdoe -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
  [Parameter(Mandatory)][string]$SamAccountName
)
$ErrorActionPreference = "Stop"
$logFolder  = "C:\Lab\Logs"
$disabledOU = "OU=Disabled Users,OU=LAB,DC=lab,DC=internal"

$user = Get-ADUser -Identity $SamAccountName -Properties MemberOf

# Safety checks: never touch admin accounts, never run twice
if ($user.DistinguishedName -like "*OU=Admins,*") { throw "$SamAccountName is an admin account. Offboard it by hand." }
if (-not $user.Enabled) { throw "$SamAccountName is already disabled." }

if ($PSCmdlet.ShouldProcess($SamAccountName, "Disable, remove groups and move to Disabled Users")) {
  New-Item -ItemType Directory -Path $logFolder -Force | Out-Null

  # Save the group list first, so it can be restored
  $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
  $groupFile = "$logFolder\$SamAccountName-groups-$stamp.txt"
  $user.MemberOf | Set-Content -Path $groupFile

  # Disable first: that is what ends their access
  Disable-ADAccount -Identity $SamAccountName
  foreach ($group in $user.MemberOf) {
    Remove-ADGroupMember -Identity $group -Members $SamAccountName -Confirm:$false
  }
  Set-ADUser -Identity $SamAccountName -Description "Disabled $(Get-Date -Format 'yyyy-MM-dd') by $env:USERNAME"
  Move-ADObject -Identity $user.DistinguishedName -TargetPath $disabledOU

  "$(Get-Date -Format s),$env:USERNAME,disabled,$SamAccountName" | Add-Content -Path "$logFolder\Offboarding.log"
  Write-Host "Offboarded $SamAccountName. Groups saved to $groupFile"
}