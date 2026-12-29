-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices

config.color_scheme = "Tokyo Night Moon"

config.font = wezterm.font("JetBrains Mono")
config.font_size = 12

config.initial_cols = 80
config.initial_rows = 24

config.enable_tab_bar = false

config.window_decorations = "RESIZE"

config.window_background_opacity = 0.8

config.keys = {
	-- Split right (horizontal)
	{
		key = "|",
		mods = "ALT|SHIFT",
		action = wezterm.action.SplitPane({
			direction = "Right",
			size = { Percent = 50 },
		}),
	},
	-- Split down (vertical)
	{
		key = "_",
		mods = "ALT|SHIFT",
		action = wezterm.action.SplitPane({
			direction = "Down",
			size = { Percent = 22 },
		}),
	},
	-- Navigate panes with Alt + h/j/k/l
	{ key = "h", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Left") },
	{ key = "j", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Down") },
	{ key = "k", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Up") },
	{ key = "l", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Right") },

	-- Interactive pane selector / swapper
	{
		key = "p",
		mods = "ALT",
		action = wezterm.action.PaneSelect({ mode = "Activate" }),
	},
}
-- inactive pane brightness and saturation
config.inactive_pane_hsb = {
	saturation = 1.0,
	brightness = 1.0,
}

-- and finally, return the configuration to wezterm
return config
