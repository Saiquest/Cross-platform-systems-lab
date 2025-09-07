param([string]$Source=(Join-Path $env:USERPROFILE 'Documents'), [string]$Dest='D:/Backups/Docs')
$stamp = Get-Date -Format yyyy-MM-dd
$target = Join-Path $Dest "docs-$stamp"
New-Item -ItemType Directory -Force -Path $target | Out-Null
robocopy $Source $target /MIR /R:1 /W:1 /XD 'Temp'
Write-Host "[OK] Backup -> $target"