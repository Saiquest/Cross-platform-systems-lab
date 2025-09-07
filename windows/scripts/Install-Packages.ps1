$apps = @('Git.Git','7zip.7zip','Notepad++.Notepad++','Microsoft.Sysinternals')
foreach ($a in $apps) {
winget install --id $a --silent --accept-package-agreements --accept-source-agreements
}
Write-Host "[OK] Packages installed via winget"