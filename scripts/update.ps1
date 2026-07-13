# Affey Update

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "Affey Update" -ForegroundColor Cyan
Write-Host "============"
Write-Host ""


# --------------------------------------------------
# Packages WinGet gérés par Affey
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
    "JesseDuffield.lazygit",
    "EclipseAdoptium.Temurin.25.JDK",
	"BurntSushi.ripgrep"
)


foreach ($pkg in $packages) {

    Write-Host ""
    Write-Host "Mise a jour : $pkg" -ForegroundColor Yellow

    winget upgrade `
        --id $pkg `
        -e `
        --accept-source-agreements `
        --accept-package-agreements

}


# --------------------------------------------------
# Chocolatey
# --------------------------------------------------

if (Get-Command choco -ErrorAction SilentlyContinue) {

    Write-Host ""
    Write-Host "Mise a jour : Maven" -ForegroundColor Yellow

    choco upgrade maven -y

}


# --------------------------------------------------
# Neovim
# --------------------------------------------------

# Neovim

if (Get-Command nvim -ErrorAction SilentlyContinue) {

    Write-Host ""
    Write-Host "Mise a jour des plugins Neovim..." -ForegroundColor Yellow

    nvim --headless "+Lazy! sync" +qa

}


Write-Host ""
Write-Host "Mise a jour terminee." -ForegroundColor Green