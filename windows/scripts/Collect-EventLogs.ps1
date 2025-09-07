param([string]$Out=(Join-Path $env:TEMP ("lab-system-logs-" + (Get-Date -Format yyyy-MM-dd) + ".evtx")))
wevtutil epl System $Out
Write-Host "[OK] Exported System log -> $Out"