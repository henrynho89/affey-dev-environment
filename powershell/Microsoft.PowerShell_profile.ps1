#requires -Version 7.0

# ============================================================
# PowerShell Profile - WezTerm Developer Setup
# ============================================================

# -----------------------------
# Oh My Posh - Prompt moderne
# -----------------------------
oh-my-posh init pwsh --config "$HOME\.config\affey\ohmyposh\affey.omp.json" | Invoke-Expression


# -----------------------------
# zoxide - Navigation intelligente
# -----------------------------
if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    Invoke-Expression (& zoxide init powershell | Out-String)
}


# -----------------------------
# fzf
# -----------------------------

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


# -----------------------------
# lazygit shortcut
# -----------------------------

function lg {
    lazygit
}


# -----------------------------
# eza - remplacement de ls
# -----------------------------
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


# -----------------------------
# bat - meilleur affichage fichiers
# -----------------------------
if (Get-Command bat -ErrorAction SilentlyContinue) {

    function cat {
        bat $args
    }
}


# -----------------------------
# Git - alias rapides
# -----------------------------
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


# -----------------------------
# Raccourcis dossiers
# -----------------------------
function .. {
    Set-Location ..
}

function ... {
    Set-Location ../..
}


# -----------------------------
# Nettoyage écran
# -----------------------------
function c {
    Clear-Host
}


# -----------------------------
# Informations système rapides
# -----------------------------
function sysinfo {
    Write-Host "PowerShell :" $PSVersionTable.PSVersion
    Write-Host "Machine    :" $env:COMPUTERNAME
    Write-Host "Utilisateur:" $env:USERNAME
}


# -----------------------------
# Test des icônes Nerd Font
# -----------------------------
function icons {
    Write-Host "Git       "
    Write-Host "Folder    "
    Write-Host "Terminal  "
    Write-Host "File      󰈙"
}


# Message de bienvenue
# ============================================================
# Welcome Banner - Affey
# ============================================================

Clear-Host

Write-Host ""

Write-Host "        █████╗ ███████╗███████╗███████╗██╗   ██╗" -ForegroundColor Cyan
Write-Host "       ██╔══██╗██╔════╝██╔════╝██╔════╝╚██╗ ██╔╝" -ForegroundColor Cyan
Write-Host "       ███████║█████╗  █████╗  █████╗   ╚████╔╝ " -ForegroundColor Green
Write-Host "       ██╔══██║██╔══╝  ██╔══╝  ██╔══╝    ╚██╔╝  " -ForegroundColor Green
Write-Host "       ██║  ██║██║     ██║     ███████╗   ██║   " -ForegroundColor Yellow
Write-Host "       ╚═╝  ╚═╝╚═╝     ╚═╝     ╚══════╝   ╚═╝   " -ForegroundColor Yellow


Write-Host "        ✨ Welcome to Affey ✨" -ForegroundColor Cyan
Write-Host "        🚀 Happy coding, $env:USERNAME !" -ForegroundColor Green

Write-Host ""

Write-Host "        🖥️  System     : $env:COMPUTERNAME" -ForegroundColor White
Write-Host "        ⚡ PowerShell  : $($PSVersionTable.PSVersion)" -ForegroundColor White
Write-Host "        📁 Location    : $(Get-Location)" -ForegroundColor White


Write-Host "        ─────────────────────────────" -ForegroundColor DarkGray
Write-Host "        Available commands" -ForegroundColor Yellow
Write-Host "        ─────────────────────────────" -ForegroundColor DarkGray


Write-Host "        📂 ll          → files with icons" -ForegroundColor White
Write-Host "        🌱 gs          → git status" -ForegroundColor White
Write-Host "        🔍 fzf         → fuzzy search" -ForegroundColor White
Write-Host "        🚀 z <folder>  → quick navigation" -ForegroundColor White
Write-Host "        📝 lazygit     → git interface" -ForegroundColor White
