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
config.window_background_opacity = 0.95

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
config.keys = {
  -- Coller
  {
    key = "v",
    mods = "CTRL",
    action = wezterm.action.PasteFrom("Clipboard"),
  },
  -- Recharge la config sans redémarrer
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
  -- Split horizontal
  {
    key = "D",
    mods = "CTRL|SHIFT",
    action = wezterm.action.SplitHorizontal {
      domain = "CurrentPaneDomain",
    },
  },
  -- Split vertical
  {
    key = "D",
    mods = "CTRL|SHIFT|ALT",
    action = wezterm.action.SplitVertical {
      domain = "CurrentPaneDomain",
    },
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