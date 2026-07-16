-- lua/glitch/palette.lua
-- single source of truth for the rig: tmux, starship, and this colorscheme
-- all read from this same dracula-cyan derived set.

return {
	bg = "#1e1f29",
	bg_alt = "#282a36",
	bg_float = "#191a21",
	bg_visual = "#3e4a5b",
	line = "#44475a",
	selection = "#44475a",
	comment = "#6272a4",

	fg = "#f8f8f2",
	fg_dim = "#c0c2d6",
	fg_gutter = "#454a5e",

	cy = "#8be9fd", -- signature accent (starship/tmux active border)
	cy_d = "#5fb3c7",
	mg = "#bd93f9",
	pk = "#ff79c6",
	gr = "#50fa7b",
	ye = "#f1fa8c",
	rd = "#ff5555",
	or_ = "#ffb86c",

	none = "NONE",
}
