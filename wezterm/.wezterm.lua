-- Charge le module WezTerm
local wezterm = require 'wezterm'

-- Crée un objet de configuration
local config = wezterm.config_builder()

-- Police
config.font = wezterm.font('JetBrainsMono Nerd Font')
config.font_size = 14

-- Thème
config.color_scheme = 'Catppuccin Mocha'
--config.color_scheme = "Batman"

-- Interface
-- config.hide_tab_bar_if_only_one_tab = true
--config.window_decorations = "RESIZE"

-- Transparence
config.window_background_opacity = 0.90

-- Effet Windows 11 (Mica)
--config.win32_system_backdrop = "Mica"

-- Curseur
-- config.default_cursor_style = "BlinkingBar"

-- Scrollback plus important
config.scrollback_lines = 10000

-- Performances
config.max_fps = 120
config.animation_fps = 120

config.default_prog = { "pwsh.exe" }

-- Raccourcis personnalisés
config.disable_default_key_bindings = true

config.keys = {
  -- Copier / Coller
  {
    key = "c",
    mods = "CTRL|SHIFT",
    action = wezterm.action.CopyTo("Clipboard"),
  },
  {
    key = "v",
    mods = "CTRL|SHIFT",
    action = wezterm.action.PasteFrom("Clipboard"),
  },

  -- Recharger la config
  {
    key = "R",
    mods = "CTRL|SHIFT",
    action = wezterm.action.ReloadConfiguration,
  },

  -- Nouvel onglet
  {
    key = "T",
    mods = "CTRL|SHIFT",
    action = wezterm.action.SpawnTab("CurrentPaneDomain"),
  },

  -- Fermer le panneau courant
  {
    key = "W",
    mods = "CTRL|SHIFT",
    action = wezterm.action.CloseCurrentPane {
      confirm = true,
    },
  },

  -- Split horizontal (gauche/droite)
  {
    key = "D",
    mods = "CTRL|SHIFT",
    action = wezterm.action.SplitHorizontal {
      domain = "CurrentPaneDomain",
    },
  },

  -- Split vertical (haut/bas)
  {
    key = "D",
    mods = "CTRL|SHIFT|ALT",
    action = wezterm.action.SplitVertical {
      domain = "CurrentPaneDomain",
    },
  },

  -- Navigation entre panneaux
  {
    key = "h",
    mods = "ALT",
    action = wezterm.action.ActivatePaneDirection("Left"),
  },
  {
    key = "j",
    mods = "ALT",
    action = wezterm.action.ActivatePaneDirection("Down"),
  },
  {
    key = "k",
    mods = "ALT",
    action = wezterm.action.ActivatePaneDirection("Up"),
  },
  {
    key = "l",
    mods = "ALT",
    action = wezterm.action.ActivatePaneDirection("Right"),
  },

  -- Redimensionnement des panneaux
  {
    key = "LeftArrow",
    mods = "CTRL|ALT",
    action = wezterm.action.AdjustPaneSize { "Left", 5 },
  },
  {
    key = "RightArrow",
    mods = "CTRL|ALT",
    action = wezterm.action.AdjustPaneSize { "Right", 5 },
  },
  {
    key = "UpArrow",
    mods = "CTRL|ALT",
    action = wezterm.action.AdjustPaneSize { "Up", 5 },
  },
  {
    key = "DownArrow",
    mods = "CTRL|ALT",
    action = wezterm.action.AdjustPaneSize { "Down", 5 },
  },

  -- Onglet précédent/suivant
  {
    key = "LeftArrow",
    mods = "CTRL|SHIFT",
    action = wezterm.action.ActivateTabRelative(-1),
  },
  {
    key = "RightArrow",
    mods = "CTRL|SHIFT",
    action = wezterm.action.ActivateTabRelative(1),
  },
}

-- my coolnight colorscheme:
config.colors = {
	foreground = "#CBE0F0",
	background = "#011423",
	cursor_bg = "#47FF9C",
	cursor_border = "#47FF9C",
	cursor_fg = "#011423",
	selection_bg = "#033259",
	selection_fg = "#CBE0F0",
	ansi = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#0FC5ED", "#a277ff", "#24EAF7", "#24EAF7" },
	brights = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#A277FF", "#a277ff", "#24EAF7", "#24EAF7" },
}

return config