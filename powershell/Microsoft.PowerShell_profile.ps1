#requires -Version 7.0

# ============================================================
# Affey PowerShell Profile
#
# Configuration du terminal de développement Affey :
#
# - Oh My Posh      : prompt moderne
# - zoxide          : navigation intelligente
# - fzf             : recherche interactive
# - eza             : remplacement moderne de ls
# - bat             : affichage amélioré des fichiers
# - Git             : raccourcis courants
#
# Ce fichier est chargé automatiquement au démarrage
# de PowerShell 7.
# ============================================================



# ============================================================
# Oh My Posh - Prompt moderne
#
# Charge le thème Affey pour personnaliser l'invite PowerShell.
# ============================================================

if (Get-Command oh-my-posh -ErrorAction SilentlyContinue) {

    oh-my-posh init pwsh `
        --config "$HOME\.config\affey\ohmyposh\affey.omp.json" |
        Invoke-Expression

}



# ============================================================
# zoxide - Navigation intelligente
#
# Remplace cd classique par une navigation basée sur
# l'historique des dossiers visités.
# Exemple :
#     z projet
# ============================================================

if (Get-Command zoxide -ErrorAction SilentlyContinue) {

    Invoke-Expression (& zoxide init powershell | Out-String)

}



# ============================================================
# fzf - Recherche interactive
#
# Ajoute :
# - suggestions basées sur l'historique PowerShell ;
# - Ctrl+r pour rechercher une commande passée.
# ============================================================

if (Get-Command fzf -ErrorAction SilentlyContinue) {


    Set-PSReadLineOption `
        -PredictionSource History


    Set-PSReadLineKeyHandler `
        -Key Ctrl+r `
        -ScriptBlock {

            $result = fzf

            if ($result) {

                [Microsoft.PowerShell.PSConsoleReadLine]::Insert($result)

            }

        }

}



# ============================================================
# lazygit - Raccourci Git interactif
#
# Permet de lancer lazygit avec une commande courte.
# ============================================================

if (Get-Command lazygit -ErrorAction SilentlyContinue) {

    function lg {
        lazygit
    }

}



# ============================================================
# eza - Remplacement moderne de ls
#
# Ajoute :
# - icônes Nerd Font ;
# - dossiers en premier ;
# - affichage détaillé.
# ============================================================

if (Get-Command eza -ErrorAction SilentlyContinue) {


    function lx {
        eza --icons --group-directories-first @args
    }


    function ll {
        eza --icons --group-directories-first -l @args
    }


    function la {
        eza --icons --group-directories-first -la @args
    }


    function lt {
        eza --tree --icons --group-directories-first
    }

}



# ============================================================
# bat - Affichage amélioré des fichiers
#
# Remplace temporairement cat par bat lorsqu'il est disponible.
# ============================================================

if (Get-Command bat -ErrorAction SilentlyContinue) {

    function cat {
        bat $args
    }

}



# ============================================================
# Git - Alias rapides
#
# Commandes courantes pour éviter les commandes répétitives.
# ============================================================

function gs {
    git status
}


function ga {
    git add .
}


function gc {
    git commit
}


function gp {
    git push
}


function gl {
    git log --oneline --graph --decorate
}



# ============================================================
# Navigation rapide dans l'arborescence
# ============================================================

function .. {
    Set-Location ..
}


function ... {
    Set-Location ../..
}



# ============================================================
# Nettoyage écran
# ============================================================

function c {
    Clear-Host
}



# ============================================================
# Informations système rapides
# ============================================================

function sysinfo {

    Write-Host "PowerShell :" $PSVersionTable.PSVersion
    Write-Host "Machine    :" $env:COMPUTERNAME
    Write-Host "Utilisateur:" $env:USERNAME

}



# ============================================================
# Test Nerd Font
#
# Affiche quelques icônes pour vérifier que la police
# du terminal supporte les caractères.
# ============================================================

function icons {

    Write-Host "Git       "
    Write-Host "Folder    "
    Write-Host "Terminal  "
    Write-Host "File      󰈙"

}



# ============================================================
# Welcome Banner - Affey
#
# Affichage d'un résumé de l'environnement au démarrage.
# ============================================================

Clear-Host

Write-Host ""

# ------------------------------------------------------------
# Logo ASCII Affey
# ------------------------------------------------------------

$Logo = @(
"█████╗ ███████╗███████╗███████╗██╗   ██╗",
"██╔══██╗██╔════╝██╔════╝██╔════╝╚██╗ ██╔╝",
"███████║█████╗  █████╗  █████╗   ╚████╔╝ ",
"██╔══██║██╔══╝  ██╔══╝  ██╔══╝    ╚██╔╝  ",
"██║  ██║██║     ██║     ███████╗   ██║   ",
"╚═╝  ╚═╝╚═╝     ╚═╝     ╚══════╝   ╚═╝   "
)



# ------------------------------------------------------------
# Alignement du logo à droite.
#
# La position dépend de la largeur actuelle du terminal.
# ------------------------------------------------------------

$TerminalWidth = $Host.UI.RawUI.WindowSize.Width


foreach ($Line in $Logo) {

    $Padding = " " * [Math]::Max(5, $TerminalWidth - $Line.Length - 5)

    Write-Host ($Padding + $Line) -ForegroundColor Cyan

}


Write-Host ""
Write-Host "        ✨ Welcome to Affey ✨" -ForegroundColor Cyan
Write-Host "        🚀 Happy coding, $env:USERNAME !" -ForegroundColor Green

Write-Host ""

Write-Host "        🖥️  System     : $env:COMPUTERNAME" -ForegroundColor White
Write-Host "        ⚡ PowerShell  : $($PSVersionTable.PSVersion)" -ForegroundColor White
Write-Host "        📁 Location    : $(Get-Location)" -ForegroundColor White


Write-Host ""
Write-Host "        ─────────────────────────────" -ForegroundColor DarkGray
Write-Host "        Available commands" -ForegroundColor Yellow
Write-Host "        ─────────────────────────────" -ForegroundColor DarkGray


Write-Host "        📂 ll          → files with icons" -ForegroundColor White
Write-Host "        🌱 gs          → git status" -ForegroundColor White
Write-Host "        🔍 Ctrl+r      → fuzzy history search" -ForegroundColor White
Write-Host "        🚀 z <folder>  → quick navigation" -ForegroundColor White
Write-Host "        📝 lg          → lazygit interface" -ForegroundColor White

Write-Host ""