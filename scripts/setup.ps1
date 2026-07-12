# Affey Manager

# Menu principal de gestion de l'environnement

$ErrorActionPreference = "Stop"

$ScriptPath = $PSScriptRoot

function Show-Menu {


Clear-Host

Write-Host ""
Write-Host "╔════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║    🚀 Affey Environment    ║" -ForegroundColor Cyan
Write-Host "╠════════════════════════════╣" -ForegroundColor Cyan
Write-Host "║ 1. Installer               ║"
Write-Host "║ 2. Mettre à jour           ║"
Write-Host "║ 3. Sauvegarder             ║"
Write-Host "║ 4. Diagnostic              ║"
Write-Host "║ 5. Neovim sync             ║"
Write-Host "║ 6. Quitter                 ║"
Write-Host "╚════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""


}

function Run-Script {


param(
    [string]$Script
)

$File = Join-Path $ScriptPath $Script

if (Test-Path $File) {

    & $File

}
else {

    Write-Host "Script introuvable : $File" -ForegroundColor Red

}


}

while ($true) {


Show-Menu

$choice = Read-Host "Choisir une option"

switch ($choice) {

    "1" {
        Run-Script "install.ps1"
    }

    "2" {
        Run-Script "update.ps1"
    }

    "3" {
        Run-Script "backup.ps1"
    }

    "4" {
        Run-Script "doctor.ps1"
    }
	
	"5" {
		nvim --headless "+Lazy! sync" +qa
	}

    "6" {
        Write-Host ""
        Write-Host "👋 Fermeture Affey" -ForegroundColor Green
        break
    }

    default {

        Write-Host ""
        Write-Host "Choix invalide" -ForegroundColor Red

    }

}

Pause

}
