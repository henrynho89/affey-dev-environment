# ------------------------------------------------------------
# Affey Dev Environment Setup
# Installation et configuration de l'environnement de développement
# ------------------------------------------------------------

# Arrête immédiatement le script dès qu'une commande PowerShell échoue.
# Cela évite de continuer une installation dans un état incohérent.
$ErrorActionPreference = "Stop"

# ------------------------------------------------------------
# Affichage de l'en-tête
# ------------------------------------------------------------
Write-Host ""
Write-Host "Affey Dev Environment Setup" -ForegroundColor Cyan
Write-Host "==========================="
Write-Host ""

# ------------------------------------------------------------
# Détermine la racine du dépôt Affey.
#
# Le script se trouve normalement dans :
# Affey\scripts\install.ps1
#
# On remonte d'un niveau pour obtenir :
# Affey\
# ------------------------------------------------------------
$AffeyRoot = Split-Path $PSScriptRoot -Parent

Write-Host "Affey root : $AffeyRoot"



# --------------------------------------------------
# Vérifie la présence de Winget.
#
# Winget est utilisé pour installer les outils nécessaires.
# --------------------------------------------------

if (!(Get-Command winget -ErrorAction SilentlyContinue)) {

    Write-Host "winget introuvable" -ForegroundColor Red
    exit 1

}



# --------------------------------------------------
# Installation des outils principaux
# --------------------------------------------------

$packages = @(
	"Microsoft.PowerShell",
    "Git.Git",
    "Neovim.Neovim",
    "wez.wezterm",
    "JanDeDobbeleer.OhMyPosh",
    "eza-community.eza",
    "ajeetdsouza.zoxide",
    "junegunn.fzf",
    "sharkdp.bat",
	"BurntSushi.ripgrep.MSVC",
    "JesseDuffield.lazygit"
    #"EclipseAdoptium.Temurin.25.JDK"
)


# Installe chaque outil via Winget.
foreach ($pkg in $packages) {

    Write-Host ""
    Write-Host "Installation : $pkg" -ForegroundColor Yellow


    winget install `
        --id $pkg `
        -e `
        --accept-source-agreements `
        --accept-package-agreements

}



# --------------------------------------------------
# Installation Chocolatey
# --------------------------------------------------

Write-Host ""
Write-Host "Verification Chocolatey" -ForegroundColor Cyan


if (!(Get-Command choco -ErrorAction SilentlyContinue)) {

    Write-Host "Installation Chocolatey..." -ForegroundColor Yellow


    Set-ExecutionPolicy Bypass `
        -Scope Process `
        -Force


    [System.Net.ServicePointManager]::SecurityProtocol =
        [System.Net.ServicePointManager]::SecurityProtocol -bor 3072


    Invoke-Expression (
        (New-Object System.Net.WebClient).DownloadString(
            'https://community.chocolatey.org/install.ps1'
        )
    )


    $env:Path += ";$env:ALLUSERSPROFILE\chocolatey\bin"

}
else {

    Write-Host "Chocolatey deja installe" -ForegroundColor Green

}



# --------------------------------------------------
# Installation Maven: J'ai mis en commentaire car je prefere installer Maven manuellement. A decommenter si vous voulez l'installer via Chocolatey.
# --------------------------------------------------

#Write-Host ""
#Write-Host "Installation Maven" -ForegroundColor Yellow


#if (!(Get-Command mvn -ErrorAction SilentlyContinue)) {

#    choco install maven -y

#}
#else {

#    Write-Host "Maven deja installe" -ForegroundColor Green

#}



# ------------------------------------------------------------
# Création d'un lien symbolique sécurisé.
#
# Avant de remplacer une configuration existante :
# - vérifie si un lien existe déjà ;
# - évite de recréer un lien identique ;
# - sauvegarde l'ancienne configuration.
#
# Les sauvegardes restent dans le même emplacement :
#
# Exemple :
#
# .wezterm.lua
# .wezterm.lua.backup
#     └── 20260730-121655
#         └── .wezterm.lua
#
# ------------------------------------------------------------
function Link-Config {

    param(
        [string]$Source,
        [string]$Target
    )

    # Si une configuration existe déjà, elle est sauvegardée avant remplacement.
    if (Test-Path $Target) {

        $Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

        $BackupDir = "$Target.backup\$Timestamp"

        Write-Host "📦 Sauvegarde de $Target"

        # Création du dossier de sauvegarde.
        New-Item `
            -ItemType Directory `
            -Path $BackupDir `
            -Force | Out-Null

        # Déplace la configuration existante dans son backup.
        Move-Item `
            -Path $Target `
            -Destination $BackupDir

        Write-Host "✔ Sauvegarde créée : $BackupDir"
    }

    # Création du lien symbolique vers la configuration du dépôt.
    New-Item `
        -ItemType SymbolicLink `
        -Path $Target `
        -Target $Source | Out-Null

    Write-Host "🔗 Lien créé : $Target"
}



# --------------------------------------------------
# Création liens configuration
# --------------------------------------------------

Write-Host ""
Write-Host "Creation des liens de configuration" -ForegroundColor Cyan


# WezTerm
Link-Config `
    "$AffeyRoot\wezterm\.wezterm.lua" `
    "$HOME\.wezterm.lua"


# Neovim
Link-Config `
    "$AffeyRoot\nvim" `
    "$env:LOCALAPPDATA\nvim"

# PowerShell Profile
$DocumentsPath = [Environment]::GetFolderPath("MyDocuments")

$PowerShellProfileDir = Join-Path $DocumentsPath "PowerShell"

if (!(Test-Path $PowerShellProfileDir)) {

    New-Item `
        -ItemType Directory `
        -Path $PowerShellProfileDir `
        -Force | Out-Null

}

Link-Config `
    "$AffeyRoot\powershell\Microsoft.PowerShell_profile.ps1" `
    "$PowerShellProfileDir\Microsoft.PowerShell_profile.ps1"


# --------------------------------------------------
# Vérification finale
# --------------------------------------------------

Write-Host ""
Write-Host "Verification des outils" -ForegroundColor Cyan


$tools = @(
    "git",
    "nvim",
    "wezterm",
    "oh-my-posh",
    "eza",
    "zoxide",
    "fzf",
    "bat",
    "lazygit",
    "java",
    "mvn",
	"rg"
)



foreach ($tool in $tools) {

    if (Get-Command $tool -ErrorAction SilentlyContinue) {

        Write-Host "[OK] $tool" -ForegroundColor Green

    }
    else {

        Write-Host "[MANQUANT] $tool" -ForegroundColor Red

    }

}



Write-Host ""
Write-Host "Installation terminee" -ForegroundColor Green
Write-Host "Redemarrez PowerShell pour actualiser le PATH."
