$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "🚀 Affey Dev Environment Setup" -ForegroundColor Cyan
Write-Host "============================="
Write-Host ""

$AffeyRoot = Split-Path $PSScriptRoot -Parent

Write-Host "📁 Affey root : $AffeyRoot"

if (!(Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "❌ winget introuvable" -ForegroundColor Red
    exit 1
}

$packages = @(
    "wez.wezterm",
    "Neovim.Neovim",
    "JanDeDobbeleer.OhMyPosh",
    "eza-community.eza",
    "Git.Git"
)

foreach ($pkg in $packages) {

    Write-Host ""
    Write-Host "📦 Installation $pkg" -ForegroundColor Yellow

    winget install `
        --id $pkg `
        --accept-source-agreements `
        --accept-package-agreements
}


Write-Host ""
Write-Host "🔗 Création des liens"

function Link-Config {

    param(
        $Source,
        $Target
    )

    if (Test-Path $Target) {
        Remove-Item $Target -Force -Recurse
    }

    New-Item `
        -ItemType SymbolicLink `
        -Path $Target `
        -Target $Source

    Write-Host "✔ $Target"
}


Link-Config `
"$AffeyRoot\.wezterm.lua" `
"$HOME\.wezterm.lua"


Link-Config `
"$AffeyRoot\nvim" `
"$env:LOCALAPPDATA\nvim"


Write-Host ""
Write-Host "✅ Installation terminée" -ForegroundColor Green