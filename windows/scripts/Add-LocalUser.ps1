param(
    [string]$User = "labuser",
    [switch]$AddToAdministrators
)

if (Get-LocalUser -Name $User -ErrorAction SilentlyContinue) {
    Write-Host "[INFO] User $User exists"
} else {
    $Password = Read-Host -AsSecureString "Enter password for $User"

    New-LocalUser -Name $User -Password $Password -FullName "Lab User" -Description "Cross-platform lab user"
    Add-LocalGroupMember -Group "Users" -Member $User

    if ($AddToAdministrators) {
        Add-LocalGroupMember -Group "Administrators" -Member $User
    }

    Write-Host "[OK] Created user $User"
}
