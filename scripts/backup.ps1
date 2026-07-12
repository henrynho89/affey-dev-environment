Write-Host ""
Write-Host "💾 Backup Affey" -ForegroundColor Cyan
Write-Host ""

$Backup = "$HOME\Desktop\affey-backup-$(Get-Date -Format yyyy-MM-dd)"

New-Item `
-Type Directory `
-Path $Backup `
-Force


Copy-Item `
"$HOME\.wezterm.lua" `
"$Backup\wezterm.lua"


Copy-Item `
"$env:LOCALAPPDATA\nvim" `
"$Backup\nvim" `
-Recurse `
-Force


Copy-Item `
"$PROFILE" `
"$Backup\PowerShell_profile.ps1"


Write-Host ""
Write-Host "Backup créé :"
Write-Host $Backup
