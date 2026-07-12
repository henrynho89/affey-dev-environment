Write-Host ""
Write-Host "🩺 Affey Doctor" -ForegroundColor Cyan
Write-Host "==============="
Write-Host ""

$commands = @(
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
    "mvn"
)


foreach ($cmd in $commands) {

    if (Get-Command $cmd -ErrorAction SilentlyContinue) {

        Write-Host "✔ $cmd" -ForegroundColor Green

    }
    else {

        Write-Host "✘ $cmd absent" -ForegroundColor Red
    }
}


Write-Host ""
Write-Host "Versions :"
Write-Host ""

git --version
nvim --version | Select-Object -First 1
java -version
mvn -version

Write-Host ""
Write-Host "Diagnostic terminé."