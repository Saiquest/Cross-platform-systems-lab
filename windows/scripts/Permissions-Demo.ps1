$path = 'C:/LabShare'
New-Item -ItemType Directory -Force -Path $path | Out-Null
icacls $path /grant "$env:UserName:(OI)(CI)M" /T
Write-Host "[OK] Created $path and granted Modify to current user"