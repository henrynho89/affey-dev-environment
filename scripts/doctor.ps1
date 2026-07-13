# Affey Doctor

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "Affey Doctor" -ForegroundColor Cyan
Write-Host "============"
Write-Host ""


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


Write-Host "Outils installes"
Write-Host "----------------"

foreach ($cmd in $commands) {

    $tool = Get-Command $cmd -ErrorAction SilentlyContinue

    if ($tool) {

        Write-Host "[OK]  $cmd" -ForegroundColor Green

    }
    else {

        Write-Host "[KO]  $cmd" -ForegroundColor Red

    }
}


Write-Host ""
Write-Host "Versions"
Write-Host "--------"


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


Write-Host ""
Write-Host "Java"
Write-Host "----"

if (Get-Command java -ErrorAction SilentlyContinue) {

    Write-Host "Executable : $((Get-Command java).Source)"

    if ($env:JAVA_HOME) {
        Write-Host "JAVA_HOME  : $env:JAVA_HOME"
    }

}


Write-Host ""
Write-Host "PowerShell"
Write-Host "----------"

Write-Host "Version : $($PSVersionTable.PSVersion)"
Write-Host "Profile : $PROFILE"


Write-Host ""
Write-Host "Diagnostic termine." -ForegroundColor Green