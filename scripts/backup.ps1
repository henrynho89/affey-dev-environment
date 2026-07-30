# ------------------------------------------------------------
# Affey Backup
#
# Sauvegarde les fichiers de configuration utilisateur utilisés
# par l'environnement Affey :
#
# - WezTerm
# - Neovim
# - Profil PowerShell
# - Configuration Affey
#
# Les fichiers originaux ne sont jamais modifiés.
# ------------------------------------------------------------


# Arrête immédiatement le script dès qu'une commande PowerShell échoue.
# Cela évite de créer une sauvegarde partiellement incomplète.
$ErrorActionPreference = "Stop"



# ------------------------------------------------------------
# Affichage de l'en-tête
# ------------------------------------------------------------

Write-Host ""
Write-Host "Backup Affey" -ForegroundColor Cyan
Write-Host "============"
Write-Host ""



# ------------------------------------------------------------
# Création du dossier de sauvegarde.
#
# Chaque sauvegarde possède son propre dossier avec la date
# et l'heure afin de conserver un historique.
#
# Exemple :
# Desktop\affey-backup-20260730-123100
# ------------------------------------------------------------

$Backup = "$HOME\Desktop\affey-backup-$(Get-Date -Format yyyyMMdd-HHmmss)"


New-Item `
    -ItemType Directory `
    -Path $Backup `
    -Force | Out-Null



# ------------------------------------------------------------
# Fonction générique de sauvegarde.
#
# Copie un fichier ou un dossier uniquement s'il existe.
# Les éléments absents sont simplement signalés.
# ------------------------------------------------------------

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


        Write-Host "OK : $Destination" -ForegroundColor Green

    }
    else {

        Write-Host "Absent : $Source" -ForegroundColor DarkGray

    }

}



# ------------------------------------------------------------
# Sauvegarde WezTerm.
#
# Contient les préférences du terminal.
# ------------------------------------------------------------

Backup-Item `
    "$HOME\.wezterm.lua" `
    "$Backup\wezterm.lua"



# ------------------------------------------------------------
# Sauvegarde Neovim.
#
# Contient les plugins, raccourcis et paramètres de l'éditeur.
# ------------------------------------------------------------

Backup-Item `
    "$env:LOCALAPPDATA\nvim" `
    "$Backup\nvim"



# ------------------------------------------------------------
# Sauvegarde du profil PowerShell 7.
#
# Contient les alias, fonctions et personnalisations du shell.
# ------------------------------------------------------------

Backup-Item `
    "$PROFILE" `
    "$Backup\Microsoft.PowerShell_profile.ps1"



# ------------------------------------------------------------
# Sauvegarde de la configuration Affey.
#
# Contient les fichiers de configuration propres au projet.
# ------------------------------------------------------------

Backup-Item `
    "$HOME\.config\affey" `
    "$Backup\affey"



# ------------------------------------------------------------
# Fin de la sauvegarde.
# ------------------------------------------------------------

Write-Host ""
Write-Host "Backup termine :" -ForegroundColor Green
Write-Host $Backup