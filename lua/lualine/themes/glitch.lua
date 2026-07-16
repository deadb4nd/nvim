-- lua/lualine/themes/glitch.lua

local c = {
	bg = "#1e1f29",
	bg_alt = "#282a36",
	fg = "#f8f8f2",
	fg_dim = "#6272a4",
	line = "#44475a",
	cy = "#8be9fd", -- normal
	mg = "#bd93f9", -- insert
	pk = "#ff79c6", -- visual
	gr = "#50fa7b", -- command
	ye = "#f1fa8c", -- pending / select
	rd = "#ff5555", -- replace
	or_ = "#ffb86c",
}

local glitch = {}

glitch.normal = {
	a = { bg = c.cy, fg = c.bg, gui = "bold" },
	b = { bg = c.line, fg = c.fg },
	c = { bg = c.bg_alt, fg = c.fg_dim },
}

glitch.insert = {
	a = { bg = c.mg, fg = c.bg, gui = "bold" },
	b = { bg = c.line, fg = c.fg },
	c = { bg = c.bg_alt, fg = c.fg_dim },
}

glitch.visual = {
	a = { bg = c.pk, fg = c.bg, gui = "bold" },
	b = { bg = c.line, fg = c.fg },
	c = { bg = c.bg_alt, fg = c.fg_dim },
}

glitch.replace = {
	a = { bg = c.rd, fg = c.bg, gui = "bold" },
	b = { bg = c.line, fg = c.fg },
	c = { bg = c.bg_alt, fg = c.fg_dim },
}

glitch.command = {
	a = { bg = c.gr, fg = c.bg, gui = "bold" },
	b = { bg = c.line, fg = c.fg },
	c = { bg = c.bg_alt, fg = c.fg_dim },
}

glitch.terminal = {
	a = { bg = c.or_, fg = c.bg, gui = "bold" },
	b = { bg = c.line, fg = c.fg },
	c = { bg = c.bg_alt, fg = c.fg_dim },
}

glitch.inactive = {
	a = { bg = c.bg_alt, fg = c.fg_dim, gui = "bold" },
	b = { bg = c.bg_alt, fg = c.fg_dim },
	c = { bg = c.bg_alt, fg = c.fg_dim },
}

return glitch
