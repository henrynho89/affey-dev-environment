# Affey Backup

$ErrorActionPreference = "Stop"


Write-Host ""
Write-Host "Backup Affey" -ForegroundColor Cyan
Write-Host ""


$Backup = "$HOME\Desktop\affey-backup-$(Get-Date -Format yyyy-MM-dd)"


New-Item `
    -ItemType Directory `
    -Path $Backup `
    -Force | Out-Null



function Backup-Item {

    param(
        [string]$Source,
        [string]$Destination
    )


    if (Test-Path $Source) {

        Write-Host "Backup : $Source" -ForegroundColor Yellow

        Copy-Item `
            $Source `
            $Destination `
            -Recurse `
            -Force

    }
    else {

        Write-Host "Absent : $Source" -ForegroundColor DarkGray

    }

}



# WezTerm

Backup-Item `
    "$HOME\.wezterm.lua" `
    "$Backup\wezterm.lua"



# Neovim

Backup-Item `
    "$env:LOCALAPPDATA\nvim" `
    "$Backup\nvim"



# Profil PowerShell 7

Backup-Item `
    "$PROFILE" `
    "$Backup\Microsoft.PowerShell_profile.ps1"



# Configuration Affey

Backup-Item `
    "$HOME\.config\affey" `
    "$Backup\affey"



Write-Host ""
Write-Host "Backup termine :" -ForegroundColor Green
Write-Host $Backup