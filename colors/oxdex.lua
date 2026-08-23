local M = {}


M.base_30 = {
	white = "#abb2bf",
	darker_black = "#181a1f",
	black = "#1b1e23",
	black2 = "#1e2127",
	one_bg = "#1b1e23",
	one_bg2 = "#2c313a",
	one_bg3 = "#404859",

	grey = "#5c6370",
	grey_fg = "#636d83",
	grey_fg2 = "#828997",
	light_grey = "#9da5b4",

	red = "#e06c75",
	baby_pink = "#e06c75",
	pink = "#be5046",

	green = "#98c379",
	vibrant_green = "#98c379",

	blue = "#61afef",
	nord_blue = "#528bff",

	yellow = "#e5c07b",
	sun = "#e5c07b",

	purple = "#c678dd",
	dark_purple = "#c678dd",

	cyan = "#56b6c2",
	teal = "#56b6c2",

	orange = "#d19a66",

	line = "#181a1f",

	statusline_bg = "#1b1e23",
	lightbg = "#2c313a",
	pmenu_bg = "#404859",
	folder_bg = "#61afef",
}

M.base_16 = {
	base00 = "#1b1e23",
	base01 = "#181a1f",
	base02 = "#2c313a",
	base03 = "#404859",

	base04 = "#636d83",
	base05 = "#abb2bf",
	base06 = "#d7dae0",
	base07 = "#ffffff",

	base08 = "#e06c75",
	base09 = "#d19a66",
	base0A = "#e5c07b",
	base0B = "#98c379",
	base0C = "#56b6c2",
	base0D = "#61afef",
	base0E = "#c678dd",
	base0F = "#be5046",
}

M.polish_hl = {
	defaults = {
		Normal       = { fg = "#abb2bf", bg = "#1b1e23" },
		NormalNC     = { fg = "#9da5b4", bg = "#1b1e23" },
		NormalFloat  = { fg = "#abb2bf", bg = "#1b1e23" },
		FloatBorder  = { fg = "#3a3f4b", bg = "#1b1e23" },

		CursorLine   = { bg = "#1e2127" },
		ColorColumn  = { bg = "#1e2127" },
		LineNr       = { fg = "#636d83", bg = "#1b1e23" },
		CursorLineNr = { fg = "#abb2bf", bg = "#1e2127", bold = true },
		SignColumn   = { fg = "#636d83", bg = "#1b1e23" },

		Visual       = {
			fg = "#d7dae0",
			bg = "#404859",
		},

		Search       = {
			fg = "#1b1e23",
			bg = "#528bff",
		},

		IncSearch    = {
			fg = "#1b1e23",
			bg = "#528bff",
			bold = true,
		},

		Pmenu        = { fg = "#abb2bf", bg = "#1b1e23" },
		PmenuSel     = { fg = "#d7dae0", bg = "#404859", bold = true },
		PmenuThumb   = { bg = "#4e5666" },

		StatusLine   = { fg = "#9da5b4", bg = "#1b1e23" },
		StatusLineNC = { fg = "#636d83", bg = "#1b1e23" },

		Comment      = { fg = "#5c6370", italic = true },

		String       = { fg = "#98c379" },

		Number       = { fg = "#d19a66" },

		Boolean      = { fg = "#d19a66" },

		Function     = { fg = "#61afef" },

		Keyword      = { fg = "#c678dd" },

		Statement    = { fg = "#c678dd" },

		Type         = { fg = "#e5c07b" },

		Constant     = { fg = "#d19a66" },

		Identifier   = { fg = "#e06c75" },

		Operator     = { fg = "#56b6c2" },

		Special      = { fg = "#56b6c2" },
	},

	treesitter = {
		["@comment"] = { fg = "#5c6370", italic = true },
		["@string"] = { fg = "#98c379" },
		["@string.escape"] = { fg = "#56b6c2" },
		["@number"] = { fg = "#d19a66" },
		["@number.float"] = { fg = "#d19a66" },
		["@boolean"] = { fg = "#d19a66" },

		["@function"] = { fg = "#61afef" },
		["@function.call"] = { fg = "#61afef" },

		["@function.builtin"] = { fg = "#56b6c2" },
		["@function.method"] = { fg = "#61afef" },
		["@function.method.call"] = { fg = "#61afef" },

		["@keyword"] = { fg = "#c678dd" },

		["@keyword.function"] = { fg = "#c678dd" },
		["@keyword.return"] = { fg = "#c678dd" },
		["@keyword.operator"] = { fg = "#c678dd" },
		["@operator"] = { fg = "#56b6c2" },

		["@type"] = { fg = "#e5c07b" },
		["@type.builtin"] = { fg = "#e5c07b" },

		["@variable"] = { fg = "#abb2bf" },
		["@variable.parameter"] = { fg = "#abb2bf" },
		["@variable.builtin"] = { fg = "#e06c75" },
		["@constant"] = { fg = "#d19a66" },
		["@constant.builtin"] = { fg = "#d19a66" },

		["@property"] = { fg = "#e06c75" },
		["@field"] = { fg = "#e06c75" },
		["@punctuation.delimiter"] = { fg = "#abb2bf" },
		["@punctuation.bracket"] = { fg = "#abb2bf" },

		["@markup.heading"] = { fg = "#e06c75", bold = true },
		["@markup.link"] = { fg = "#56b6c2", underline = true },
		["@markup.link.url"] = { fg = "#56b6c2", underline = true },

		["@constant.macro"] = { fg = "#c678dd" },
		["@function.macro"] = { fg = "#56b6c2" },
		["@keyword.directive"] = { fg = "#c678dd" },
		["@keyword.directive.define"] = { fg = "#c678dd" },
	},

	nvimtree = {
		NvimTreeNormal = { fg = "#abb2bf", bg = "#1b1e23" },
		NvimTreeFolderName = { fg = "#61afef" },
		NvimTreeOpenedFolderName = { fg = "#61afef", bold = true },
		NvimTreeRootFolder = { fg = "#d7dae0", bold = true },
		NvimTreeGitDirty = { fg = "#e5c07b" },
		NvimTreeGitNew = { fg = "#98c379" },
		NvimTreeGitDeleted = { fg = "#e06c75" },
	},

	telescope = {
		TelescopeNormal = { fg = "#abb2bf", bg = "#1b1e23" },
		TelescopeBorder = { fg = "#3a3f4b", bg = "#1b1e23" },
		TelescopePromptNormal = { fg = "#abb2bf", bg = "#1e2127" },
		TelescopePromptBorder = { fg = "#3a3f4b", bg = "#1e2127" },
		TelescopeSelection = { fg = "#d7dae0", bg = "#404859", bold = true },
		TelescopeMatching = { fg = "#e5c07b", bold = true },
	},
}

M.type = "dark"

-- Bootstrap
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = M.type or "dark"
vim.g.colors_name = "one_dark_pro_ported"

local function hi(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- Apply all highlight groups
for _, section in pairs(M.polish_hl) do
	for group, opts in pairs(section) do
		hi(group, opts)
	end
end

-- Export terminal colors from base_16
vim.g.terminal_color_0 = M.base_16.base00
vim.g.terminal_color_1 = M.base_16.base08
vim.g.terminal_color_2 = M.base_16.base0B
vim.g.terminal_color_3 = M.base_16.base0A
vim.g.terminal_color_4 = M.base_16.base0D
vim.g.terminal_color_5 = M.base_16.base0E
vim.g.terminal_color_6 = M.base_16.base0C
vim.g.terminal_color_7 = M.base_16.base05
vim.g.terminal_color_8 = M.base_16.base03
vim.g.terminal_color_9 = M.base_16.base08
vim.g.terminal_color_10 = M.base_16.base0B
vim.g.terminal_color_11 = M.base_16.base0A
vim.g.terminal_color_12 = M.base_16.base0D
vim.g.terminal_color_13 = M.base_16.base0E
vim.g.terminal_color_14 = M.base_16.base0C
vim.g.terminal_color_15 = M.base_16.base07
return M
