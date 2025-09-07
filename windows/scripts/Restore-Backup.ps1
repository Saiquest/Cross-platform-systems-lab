param([string]$BackupPath, [string]$Dest=(Join-Path $env:USERPROFILE 'Documents'))
robocopy $BackupPath $Dest /E /R:1 /W:1
Write-Host "[OK] Restored $BackupPath to $Dest"