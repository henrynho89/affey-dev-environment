# Affey Dev Environment Setup

$ErrorActionPreference = "Stop"


Write-Host ""
Write-Host "Affey Dev Environment Setup" -ForegroundColor Cyan
Write-Host "==========================="
Write-Host ""


$AffeyRoot = Split-Path $PSScriptRoot -Parent

Write-Host "Affey root : $AffeyRoot"



# --------------------------------------------------
# Vérification winget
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
    "JesseDuffield.lazygit",
    "EclipseAdoptium.Temurin.25.JDK"
)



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
# Installation Maven
# --------------------------------------------------

Write-Host ""
Write-Host "Installation Maven" -ForegroundColor Yellow


if (!(Get-Command mvn -ErrorAction SilentlyContinue)) {

    choco install maven -y

}
else {

    Write-Host "Maven deja installe" -ForegroundColor Green

}



# --------------------------------------------------
# Fonction création liens
# --------------------------------------------------

function Link-Config {

    param(
        [string]$Source,
        [string]$Target
    )


    Write-Host ""
    Write-Host "Configuration lien :" -ForegroundColor Cyan
    Write-Host "Source : $Source"
    Write-Host "Target : $Target"



    # Suppression ancienne cible

    $Existing = Get-Item $Target -Force -ErrorAction SilentlyContinue


    if ($null -ne $Existing) {

        Write-Host "Suppression ancienne cible" -ForegroundColor Yellow

        Remove-Item `
            $Target `
            -Force `
            -Recurse

    }



    # Vérification source

    if (!(Test-Path $Source)) {

        Write-Host "Source introuvable : $Source" -ForegroundColor Red
        return

    }



    # Création lien

    New-Item `
        -ItemType SymbolicLink `
        -Path $Target `
        -Target $Source | Out-Null



    Write-Host "Lien cree avec succes" -ForegroundColor Green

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
