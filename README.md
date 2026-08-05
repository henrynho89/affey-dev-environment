# 🚀 Environnement DEV AFFEY

Environnement de développement Windows moderne basé sur :

- 🖥️ WezTerm
- ⚡ PowerShell 7
- 🎨 Oh My Posh + thème Affey
- 🔤 JetBrainsMono Nerd Font
- 📂 eza (ls)
- 📁 fd (find)
- 🚀 zoxide (cd)
- 🔎 fzf
- 🔍 ripgrep (rg)
- 📄 bat (cat)
- 🌱 Git
- 📝 Neovim + LazyVim
- ☕ Java 25 LTS + Maven

> Configuration personnelle de développement : terminal moderne, shell personnalisé, Neovim IDE-like et environnement Java complet.

---

# 📌 Table des matières

* [Présentation](#-présentation)
* [Architecture](#-architecture)
* [Installation](#-installation-rapide)
* [Terminal](#-terminal--wezterm)
* [PowerShell](#-powershell)
* [Oh My Posh](#-oh-my-posh)
* [eza](#-eza)
* [ripgrep (rg)](#-ripgrep-rg)
* [Neovim](#-neovim)
* [Java](#-java-development)
* [Outils complémentaires](#-outils-complémentaires)
* [Philosophie](#-philosophie)
* [Roadmap](#-roadmap)
* [Scripts Affey](#-scripts-affey)
* [Workflow recommandé](#-workflow-recommandé)

---

# 🎯 Présentation

**Affey Dev Environment** est une configuration personnelle orientée développeur.

Objectifs :

* avoir un terminal rapide et agréable ;
* travailler principalement au clavier ;
* utiliser un environnement proche d'un IDE ;
* garder une configuration portable ;
* versionner son environnement avec Git.

---

# 📁 Architecture

```text
affey-dev-environment/   # remplacer avec votre workspace
│
├── README.md
├── .gitignore
│
├── wezterm/
│   └── .wezterm.lua
│
├── powershell/
│   └── Microsoft.PowerShell_profile.ps1
│
├── ohmyposh/
│   └── affey.omp.json
│
├── nvim/
│   ├── init.lua
│   ├── lua/
│   └── lazy-lock.json
│
└── scripts/
    ├── install.ps1
    ├── backup.ps1
    ├── doctor.ps1
    ├── update.ps1
    └── setup.ps1
```

---

# ⚡ Installation rapide

## 1. Cloner le dépôt

```powershell
git clone <repository-url> ~/.config/affey
```

## 🎛️ Affey Manager : installation automatique

Vous pouvez lancer le script principal pour une installation automatique :

```powershell
.\scripts\setup.ps1
```

## 2. Installer les outils

```powershell
winget install wez.wezterm
winget install Neovim.Neovim
winget install JanDeDobbeleer.OhMyPosh
```

Installer également :

* Git
* JDK
* Maven
* JetBrainsMono Nerd Font

---

# 🖥️ Terminal : WezTerm

Configuration :

```text
wezterm/.wezterm.lua
```

Fonctionnalités :

* Catppuccin
* transparence Windows 11
* raccourcis personnalisés
* splits
* onglets
* police Nerd Font

Lien Windows :

```text
~/.wezterm.lua
        ↓
.config/affey/wezterm/.wezterm.lua
```

---

# 🐚 PowerShell

Configuration :

```text
powershell/
└── Microsoft.PowerShell_profile.ps1
```

Fonctionnalités :

* Oh My Posh
* alias modernes
* eza
* outils développeur

---

# 🎨 Oh My Posh

Thème :

```text
ohmyposh/
└── affey.omp.json
```

Style :

* Catppuccin Mocha
* Git status
* icônes Nerd Font
* informations utiles développeur

---

# 📂 eza

Remplacement moderne de `ls`.

Commandes :

```powershell
lx
```

Vue rapide avec icônes.

```powershell
ll
```

Vue détaillée.

```powershell
la
```

Vue complète.

```powershell
lt
```

Arborescence.

---

# 🔍 ripgrep (rg)

Recherche de texte ultra-rapide dans les fichiers.

Exemples :

```powershell
rg "TODO"
```

---

# 📝 Neovim

Version actuelle :

```text
NVIM v0.12.3
```

Distribution :

```text
LazyVim
```

Gestion :

```text
lazy.nvim
```

Outils :

* Mason
* Treesitter
* LSP
* Telescope

---

# ☕ Java Development

Environnement :

| Outil | Version    |
| ----- | ---------- |
| JDK   | 25.0.3 LTS |
| javac | 25.0.3     |
| Maven | 3.9.9      |

Support LazyVim :

```text
lang.java
```

Fonctionnalités :

* Java LSP
* navigation code
* autocomplétion
* diagnostics
* tests
* debug

---

# 🧰 Outils complémentaires

## Git

Gestion de versions :

```powershell
git
```

## LazyGit

Interface Git terminal :

```powershell
lazygit
```

## Recherche

Prévu :

* ripgrep
* fd
* Telescope

---

# 🧠 Philosophie

## Minimalisme

Installer uniquement ce qui apporte une vraie valeur.

## Compréhension

Chaque outil doit être maîtrisé.

## Reproductibilité

Une nouvelle machine doit pouvoir retrouver le même environnement.

## Évolution

La configuration grandit avec les besoins.

---

# 🗺️ Roadmap

## ✅ Terminé

* [x] WezTerm
* [x] Nerd Font
* [x] Oh My Posh
* [x] Thème Affey
* [x] PowerShell
* [x] eza
* [x] ripgrep (rg)
* [x] Neovim
* [x] LazyVim
* [x] Java LSP initial

## 🚀 Prochaines étapes

* [ ] Organisation finale des dotfiles
* [ ] Script d'installation automatique
* [ ] LazyGit
* [ ] Debug Java
* [ ] Tests JUnit
* [ ] Spring Boot workflow
* [ ] Docker
* [ ] WSL2
* [ ] CI GitHub Actions

---

# 👤 Affey Dev Environment

Construit avec :

* patience ;
* curiosité ;
* envie de comprendre les outils.

Un environnement développeur moderne, contrôlé et évolutif.

---

# 🛠️ Scripts Affey

Le dossier `scripts/` contient les outils permettant d'installer, maintenir et diagnostiquer l'environnement Affey.

Structure :

```text
scripts/
│
├── install.ps1
├── update.ps1
├── backup.ps1
└── doctor.ps1
```

---

## 🚀 Installation complète

Script :

```text
scripts/install.ps1
```

Rôle :

* installe les outils principaux avec `winget` ;
* vérifie les prérequis ;
* crée les liens symboliques ;
* prépare l'environnement Affey.

Outils installés :

* WezTerm
* Neovim
* Oh My Posh
* eza
* Git

Exécution :

```powershell
.\scripts\install.ps1
```

---

## 🔄 Mise à jour

Script :

```text
scripts/update.ps1
```

Rôle :

* met à jour les applications Windows ;
* synchronise les plugins Neovim ;
* maintient l'environnement à jour.

Exécution :

```powershell
.\scripts\update.ps1
```

---

## 💾 Sauvegarde

Script :

```text
scripts/backup.ps1
```

Rôle :

Sauvegarde les éléments importants :

* configuration WezTerm ;
* configuration Neovim ;
* profil PowerShell.

Exemple :

```text
Desktop/
└── affey-backup-2026-07-12/
    ├── wezterm.lua
    ├── nvim/
    └── PowerShell_profile.ps1
```

Exécution :

```powershell
.\scripts\backup.ps1
```

---

## 🩺 Diagnostic

Script :

```text
scripts/doctor.ps1
```

Rôle :

Vérifie que les outils principaux sont disponibles :

* Git
* Neovim
* WezTerm
* Oh My Posh
* eza
* Java
* Maven

Exécution :

```powershell
.\scripts\doctor.ps1
```

Exemple :

```text
✔ git
✔ nvim
✔ wezterm
✔ oh-my-posh
✔ eza
✔ java
✔ mvn
```

---

# 🔧 Workflow recommandé

Après installation :

```powershell
.\scripts\doctor.ps1
```

Avant une grosse modification :

```powershell
.\scripts\backup.ps1
```

Régulièrement :

```powershell
.\scripts\update.ps1
```

Après un changement de configuration :

```powershell
git add .
git commit -m "update affey environment"
```

---

Ces scripts permettent à Affey Dev Environment d'être facilement restaurable, maintenable et portable sur une nouvelle machine.
