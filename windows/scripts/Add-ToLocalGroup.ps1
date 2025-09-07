param([string]$User, [string]$Group)
Add-LocalGroupMember -Group $Group -Member $User
Write-Host "[OK] Added $User to $Group"