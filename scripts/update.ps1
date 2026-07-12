Write-Host ""
Write-Host "🔄 Mise à jour Affey" -ForegroundColor Cyan
Write-Host ""

Write-Host "Mise à jour Winget..."

winget upgrade --all

Write-Host ""
Write-Host "Mise à jour Neovim plugins..."

nvim --headless "+Lazy! sync" +qa

Write-Host ""
Write-Host "✅ Mise à jour terminée" -ForegroundColor Green