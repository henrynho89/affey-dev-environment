# ------------------------------------------------------------
# Affey Update
#
# Met à jour les outils utilisés par l'environnement Affey :
# - outils installés avec Winget ;
# - Maven via Chocolatey ;
# - plugins Neovim.
# ------------------------------------------------------------


# Arrête immédiatement le script dès qu'une commande PowerShell échoue.
# Cela évite de continuer une mise à jour partiellement effectuée.
$ErrorActionPreference = "Stop"



# ------------------------------------------------------------
# Affichage de l'en-tête
# ------------------------------------------------------------

Write-Host ""
Write-Host "Affey Update" -ForegroundColor Cyan
Write-Host "============"
Write-Host ""



# ------------------------------------------------------------
# Packages Winget gérés par Affey.
#
# Ces outils font partie de l'environnement de développement
# et doivent rester à jour.
# ------------------------------------------------------------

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



# ------------------------------------------------------------
# Mise à jour des applications Winget.
#
# -e force une correspondance exacte de l'identifiant.
# Les accords sont acceptés automatiquement pour permettre
# une exécution sans interaction.
# ------------------------------------------------------------

foreach ($pkg in $packages) {

    Write-Host ""
    Write-Host "Mise a jour : $pkg" -ForegroundColor Yellow


    winget upgrade `
        --id $pkg `
        -e `
        --accept-source-agreements `
        --accept-package-agreements


    # Vérifie que Winget n'a pas signalé d'erreur.
    if ($LASTEXITCODE -ne 0) {

        Write-Host "Erreur pendant la mise a jour de $pkg" -ForegroundColor Red
    }

}



# ------------------------------------------------------------
# Mise à jour de Maven.
#
# Maven est géré séparément car il est installé via Chocolatey.
# ------------------------------------------------------------

if (Get-Command choco -ErrorAction SilentlyContinue) {

    Write-Host ""
    Write-Host "Mise a jour : Maven" -ForegroundColor Yellow


    choco upgrade maven -y


    if ($LASTEXITCODE -ne 0) {

        Write-Host "Erreur pendant la mise a jour de Maven" -ForegroundColor Red
    }

}
else {

    Write-Host ""
    Write-Host "Chocolatey absent : Maven ignore" -ForegroundColor DarkYellow

}



# ------------------------------------------------------------
# Mise à jour des plugins Neovim.
#
# Lazy synchronise les plugins déclarés dans la configuration
# Neovim afin d'installer les nouvelles versions disponibles.
# ------------------------------------------------------------

if (Get-Command nvim -ErrorAction SilentlyContinue) {

    Write-Host ""
    Write-Host "Mise a jour des plugins Neovim..." -ForegroundColor Yellow


    nvim --headless "+Lazy! sync" +qa

}
else {

    Write-Host ""
    Write-Host "Neovim absent : plugins ignores" -ForegroundColor DarkYellow

}



# ------------------------------------------------------------
# Fin de la mise à jour
# ------------------------------------------------------------

Write-Host ""
Write-Host "Mise a jour terminee." -ForegroundColor Green