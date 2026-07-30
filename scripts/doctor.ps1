# ------------------------------------------------------------
# Affey Doctor
#
# Vérifie que l'environnement de développement Affey est
# correctement installé et configuré.
# ------------------------------------------------------------


# Arrête immédiatement le script dès qu'une commande PowerShell échoue.
# Cela évite de continuer un diagnostic avec des résultats incomplets.
$ErrorActionPreference = "Stop"



# ------------------------------------------------------------
# Affichage de l'en-tête
# ------------------------------------------------------------

Write-Host ""
Write-Host "Affey Doctor" -ForegroundColor Cyan
Write-Host "============"
Write-Host ""



# ------------------------------------------------------------
# Liste des outils attendus dans l'environnement de développement.
#
# Chaque commande sera vérifiée pour confirmer qu'elle est
# disponible depuis le terminal courant.
# ------------------------------------------------------------

$commands = @(
    "pwsh",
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



# ------------------------------------------------------------
# Vérification de présence des outils.
#
# Permet d'identifier rapidement les dépendances manquantes.
# ------------------------------------------------------------

Write-Host "Outils installes"
Write-Host "----------------"


foreach ($cmd in $commands) {

    # Recherche la commande dans le PATH système.
    $tool = Get-Command $cmd -ErrorAction SilentlyContinue


    if ($tool) {

        Write-Host "[OK]  $cmd" -ForegroundColor Green

    }
    else {

        Write-Host "[KO]  $cmd" -ForegroundColor Red

    }
}



# ------------------------------------------------------------
# Affichage des versions installées.
#
# Les versions permettent de diagnostiquer les problèmes
# liés à des versions incompatibles ou trop anciennes.
# ------------------------------------------------------------

Write-Host ""
Write-Host "Versions"
Write-Host "--------"



# Exécute une commande de version uniquement si elle existe.
#
# Cela évite d'afficher des erreurs pour les outils absents.
function Show-Version {

    param(
        [string]$Command,
        [string[]]$Arguments
    )


    if (Get-Command $Command -ErrorAction SilentlyContinue) {

        Write-Host ""
        Write-Host "$Command :" -ForegroundColor Cyan

        & $Command @Arguments

    }

}



# Affichage des versions principales de l'environnement.

Show-Version "pwsh" @("--version")
Show-Version "git" @("--version")
Show-Version "nvim" @("--version")
Show-Version "wezterm" @("--version")
Show-Version "oh-my-posh" @("version")
Show-Version "eza" @("--version")
Show-Version "zoxide" @("--version")
Show-Version "fzf" @("--version")
Show-Version "bat" @("--version")
Show-Version "lazygit" @("--version")
Show-Version "java" @("--version")
Show-Version "mvn" @("--version")
Show-Version "rg" @("--version")



# ------------------------------------------------------------
# Vérification des fichiers de configuration.
#
# Contrôle que les fichiers et dossiers nécessaires à Affey
# existent bien dans l'environnement utilisateur.
# ------------------------------------------------------------

Write-Host ""
Write-Host "Configuration"
Write-Host "-------------"


$items = @(
    @{ Name = "Affey"; Path = "$HOME\.config\affey" },
    @{ Name = "WezTerm"; Path = "$HOME\.wezterm.lua" },
    @{ Name = "Neovim"; Path = "$env:LOCALAPPDATA\nvim" },
    @{ Name = "PowerShell Profile"; Path = $PROFILE }
)



foreach ($item in $items) {

    if (Test-Path $item.Path) {

        Write-Host "[OK]  $($item.Name)" -ForegroundColor Green

    }
    else {

        Write-Host "[KO]  $($item.Name)" -ForegroundColor Red

    }

}



# ------------------------------------------------------------
# Informations Java.
#
# Affiche l'emplacement du JDK utilisé ainsi que JAVA_HOME.
# ------------------------------------------------------------

Write-Host ""
Write-Host "Java"
Write-Host "----"


if (Get-Command java -ErrorAction SilentlyContinue) {

    # Affiche le chemin réel de l'exécutable Java utilisé.
    Write-Host "Executable : $((Get-Command java).Source)"


    # Vérifie si JAVA_HOME est configuré.
    if ($env:JAVA_HOME) {

        Write-Host "JAVA_HOME  : $env:JAVA_HOME"

    }

}



# ------------------------------------------------------------
# Informations PowerShell.
#
# Affiche la version utilisée et le chemin du profil chargé.
# ------------------------------------------------------------

Write-Host ""
Write-Host "PowerShell"
Write-Host "----------"


Write-Host "Version : $($PSVersionTable.PSVersion)"
Write-Host "Profile : $PROFILE"



# ------------------------------------------------------------
# Fin du diagnostic.
# ------------------------------------------------------------

Write-Host ""
Write-Host "Diagnostic termine." -ForegroundColor Green