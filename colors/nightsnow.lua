-- ~/.config/nvim/colors/nightsnow.lua
--
-- "nightsnow" — a colorbuddy.nvim theme
-- v3: environment-agnostic. Ships a real dark palette AND a real light
-- palette (not just a dimmed/dimmed-less version of the same thing),
-- switched by `vim.o.background`. Cool-only accent family — no reds,
-- no heavy oranges. Variables are always the highest-contrast color
-- against whatever background you're on: snow-white on dark, deep ink
-- on light. Tuned for Rust / C++ / Go / Python via Treesitter + LSP
-- semantic tokens.
--
-- INSTALL:
--   1. Save this file as: ~/.config/nvim/colors/nightsnow.lua
--   2. Keep tjdevries/colorbuddy.nvim as a dependency (it's `require`d below).
--   3. Load it with: vim.cmd.colorscheme("nightsnow")
--   4. Swap modes any time with: :set background=light  /  :set background=dark
--      (an autocmd below reloads the scheme automatically when you do)

local ok, colorbuddy = pcall(require, "colorbuddy")
if not ok then
	vim.notify("nightsnow: colorbuddy.nvim not found", vim.log.levels.ERROR)
	return
end

local Color = require("colorbuddy.color").Color
local colors = require("colorbuddy.color").colors
local Group = require("colorbuddy.group").Group
local groups = require("colorbuddy.group").groups
local s = require("colorbuddy.style").styles

-- disable_defaults = true stops colorbuddy from auto-loading its own
-- bundled default colors/groups (colorbuddy/plugins/init.lua), which
-- otherwise runs BEFORE this file and defines its own "black", "teal",
-- "Normal", "Comment", etc. — colliding with the ones we define below.
colorbuddy.colorscheme("nightsnow", false, { disable_defaults = true })

------------------------------------------------------------
-- Palette (two variants, one hue identity)
------------------------------------------------------------
-- Both modes share the same accent family — cool blue / cyan / teal /
-- green / gold / indigo / violet / rose — just re-balanced in
-- lightness+saturation so each stays legible on its background instead
-- of washing out. No warm reds or saturated oranges in either mode.

local dark = {
	bg = "#1a1b20", -- main bg — dark but not crushed-black, holds up under glare
	bg_panel = "#141519", -- floats, popups, statusline
	bg_soft = "#26282f", -- cursorline, visual, folds
	bg_border = "#2e303a", -- window borders, separators

	fg_dim = "#6c7080", -- comments
	fg_mid = "#8b90a0", -- line numbers, punctuation, muted UI
	fg_light = "#b3b7c4", -- inactive text
	fg_base = "#dcdde3", -- default text
	fg_star = "#f7f6f2", -- ** variable names ** — warm ivory-white, the star

	blue = "#7dabf0", -- functions
	cyan = "#5cc9db", -- types / classes / namespaces
	teal = "#4fd6c4", -- operators-adjacent, string escapes
	green = "#7fd99a", -- strings
	gold = "#d9c76a", -- numbers, constants, warnings
	indigo = "#9aa0f5", -- macros, attributes/decorators
	violet = "#b18aef", -- keywords
	rose = "#e0708c", -- errors, deletions, deprecated — cool pink-red, not orange-red
}

local light = {
	bg = "#eef1f5", -- main bg — cool pale blue-gray paper, not stark white
	bg_panel = "#e5e9ef", -- floats, popups, statusline
	bg_soft = "#dbe0e8", -- cursorline, visual, folds
	bg_border = "#c8cedb", -- window borders, separators

	fg_dim = "#8a8fa0", -- comments
	fg_mid = "#6b7182", -- line numbers, punctuation, muted UI
	fg_light = "#4d5261", -- inactive text
	fg_base = "#333949", -- default text
	fg_star = "#11131c", -- ** variable names ** — deep ink, the star (highest contrast on light bg)

	blue = "#2f5fb8",
	cyan = "#127f90",
	teal = "#128273",
	green = "#3a8a4e",
	gold = "#8a6f1f",
	indigo = "#4a4fcf",
	violet = "#7a4fcf",
	rose = "#b5335a",
}

local p = (vim.o.background == "light") and light or dark

-- backgrounds
Color.new("black", p.bg)
Color.new("black_panel", p.bg_panel)
Color.new("black_soft", p.bg_soft)
Color.new("black_border", p.bg_border)
Color.new("black_select", p.bg_soft)

-- grays
Color.new("gray", p.fg_dim) -- comments
Color.new("gray_light", p.fg_mid) -- line numbers, punctuation, muted UI
Color.new("gray_lighter", p.fg_light) -- inactive text

-- foreground
Color.new("white", p.fg_base) -- default text
Color.new("snow", p.fg_star) -- ** variable names ** (the star of the show)

-- accents — cool-only family, no red/orange
Color.new("blue", p.blue) -- functions
Color.new("cyan", p.cyan) -- types / classes / namespaces
Color.new("teal", p.teal) -- operators, string escapes
Color.new("green", p.green) -- strings
Color.new("yellow", p.gold) -- numbers, constants
Color.new("indigo", p.indigo) -- macros, attributes/decorators
Color.new("purple", p.violet) -- keywords
Color.new("rose", p.rose) -- errors, deletions, deprecated

Group.new("Normal", colors.white, colors.black)
Group.new("NormalFloat", colors.white, colors.black_panel)
Group.new("FloatBorder", colors.black_border, colors.black_panel)
Group.new("SignColumn", colors.white, colors.black)
Group.new("VertSplit", colors.black_border, colors.black)
Group.new("WinSeparator", colors.black_border, colors.black)

Group.new("CursorLine", nil, colors.black_soft)
Group.new("CursorLineNr", colors.snow, colors.black)
Group.new("LineNr", colors.gray_light, colors.black)
Group.new("Visual", nil, colors.black_soft)
Group.new("VisualNOS", nil, colors.black_soft)

Group.new("Pmenu", colors.white, colors.black_panel)
Group.new("PmenuSel", colors.snow, colors.black_soft)
Group.new("PmenuSbar", nil, colors.black_panel)
Group.new("PmenuThumb", nil, colors.black_border)

Group.new("StatusLine", colors.white, colors.black_panel)
Group.new("StatusLineNC", colors.gray_light, colors.black_panel)
Group.new("TabLine", colors.gray_light, colors.black_panel)
Group.new("TabLineSel", colors.snow, colors.black_soft)
Group.new("TabLineFill", nil, colors.black)

Group.new("Search", colors.black, colors.yellow)
Group.new("IncSearch", colors.black, colors.indigo)
Group.new("MatchParen", colors.snow, colors.black_soft)

Group.new("Comment", colors.gray, nil, s.italic)
Group.new("NonText", colors.gray, nil)
Group.new("Whitespace", colors.black_border, nil)
Group.new("ColorColumn", nil, colors.black_soft)
Group.new("Folded", colors.gray_light, colors.black_soft)
Group.new("FoldColumn", colors.gray_light, colors.black)

Group.new("Directory", colors.blue, nil)
Group.new("Title", colors.snow, nil)
Group.new("ErrorMsg", colors.rose, nil)
Group.new("WarningMsg", colors.yellow, nil)
Group.new("Question", colors.green, nil)
Group.new("ModeMsg", colors.white, nil)
Group.new("MoreMsg", colors.green, nil)

Group.new("Variable", colors.snow, nil) -- not a real vim group, harmless
Group.new("Identifier", colors.snow, nil)
Group.new("Function", colors.blue, nil)
Group.new("Statement", colors.purple, nil)
Group.new("Keyword", colors.purple, nil)
Group.new("Conditional", colors.purple, nil)
Group.new("Repeat", colors.purple, nil)
Group.new("Label", colors.purple, nil)
Group.new("Operator", colors.white, nil)
Group.new("Exception", colors.purple, nil)

Group.new("PreProc", colors.indigo, nil)
Group.new("Include", colors.purple, nil)
Group.new("Define", colors.indigo, nil)
Group.new("Macro", colors.indigo, nil)

Group.new("Type", colors.cyan, nil)
Group.new("StorageClass", colors.purple, nil)
Group.new("Structure", colors.cyan, nil)
Group.new("Typedef", colors.cyan, nil)

Group.new("Constant", colors.yellow, nil)
Group.new("String", colors.green, nil)
Group.new("Character", colors.green, nil)
Group.new("Number", colors.yellow, nil)
Group.new("Boolean", colors.yellow, nil)
Group.new("Float", colors.yellow, nil)

Group.new("Special", colors.teal, nil)
Group.new("SpecialChar", colors.teal, nil)
Group.new("Delimiter", colors.gray_light, nil)
Group.new("Underlined", colors.blue, nil, s.underline)
Group.new("Ignore", colors.gray, nil)
Group.new("Todo", colors.black, colors.yellow)

Group.new("@variable", colors.snow, nil) -- ** the star **
Group.new("@variable.builtin", colors.snow, nil)
Group.new("@variable.parameter", colors.snow, nil)
Group.new("@variable.member", colors.snow, nil) -- struct/class fields

Group.new("@constant", colors.yellow, nil)
Group.new("@constant.builtin", colors.yellow, nil)
Group.new("@constant.macro", colors.indigo, nil)

Group.new("@module", colors.cyan, nil)
Group.new("@namespace", colors.cyan, nil)

Group.new("@string", colors.green, nil)
Group.new("@string.escape", colors.teal, nil)
Group.new("@string.special", colors.teal, nil)
Group.new("@character", colors.green, nil)
Group.new("@number", colors.yellow, nil)
Group.new("@number.float", colors.yellow, nil)
Group.new("@boolean", colors.yellow, nil)

Group.new("@function", colors.blue, nil)
Group.new("@function.builtin", colors.blue, nil)
Group.new("@function.call", colors.blue, nil)
Group.new("@function.macro", colors.indigo, nil)
Group.new("@function.method", colors.blue, nil)
Group.new("@function.method.call", colors.blue, nil)
Group.new("@constructor", colors.cyan, nil)

Group.new("@keyword", colors.purple, nil)
Group.new("@keyword.function", colors.purple, nil) -- fn, def, func
Group.new("@keyword.operator", colors.purple, nil)
Group.new("@keyword.return", colors.purple, nil)
Group.new("@keyword.import", colors.purple, nil) -- use, import
Group.new("@keyword.conditional", colors.purple, nil)
Group.new("@keyword.repeat", colors.purple, nil)
Group.new("@keyword.exception", colors.purple, nil)
Group.new("@keyword.storage", colors.purple, nil) -- let, mut, const, var

Group.new("@type", colors.cyan, nil)
Group.new("@type.builtin", colors.cyan, nil) -- i32, bool, string, int
Group.new("@type.definition", colors.cyan, nil) -- struct/class name
Group.new("@type.qualifier", colors.purple, nil)

Group.new("@attribute", colors.indigo, nil) -- #[derive], @decorator
Group.new("@property", colors.snow, nil)
Group.new("@field", colors.snow, nil)
Group.new("@parameter", colors.snow, nil)

Group.new("@operator", colors.white, nil)
Group.new("@punctuation", colors.gray_light, nil)
Group.new("@punctuation.bracket", colors.gray_light, nil)
Group.new("@punctuation.delimiter", colors.gray_light, nil)
Group.new("@punctuation.special", colors.teal, nil)

Group.new("@comment", colors.gray, nil, s.italic)
Group.new("@comment.documentation", colors.gray_lighter, nil)
Group.new("@tag", colors.purple, nil) -- html/jsx, go struct tags
Group.new("@tag.attribute", colors.snow, nil)
Group.new("@tag.delimiter", colors.gray_light, nil)

Group.new("@label", colors.purple, nil)
Group.new("@error", colors.rose, nil)

------------------------------------------------------------
-- LSP semantic tokens (mirrors treesitter so behavior stays
-- consistent whether highlighting comes from TS or the LSP)
------------------------------------------------------------

Group.new("@lsp.type.variable", colors.snow, nil)
Group.new("@lsp.type.parameter", colors.snow, nil)
Group.new("@lsp.type.property", colors.snow, nil)
Group.new("@lsp.type.function", colors.blue, nil)
Group.new("@lsp.type.method", colors.blue, nil)
Group.new("@lsp.type.macro", colors.indigo, nil)
Group.new("@lsp.type.type", colors.cyan, nil)
Group.new("@lsp.type.class", colors.cyan, nil)
Group.new("@lsp.type.struct", colors.cyan, nil)
Group.new("@lsp.type.enum", colors.cyan, nil)
Group.new("@lsp.type.enumMember", colors.yellow, nil)
Group.new("@lsp.type.interface", colors.cyan, nil)
Group.new("@lsp.type.namespace", colors.cyan, nil)
Group.new("@lsp.type.keyword", colors.purple, nil)
Group.new("@lsp.type.decorator", colors.indigo, nil)
Group.new("@lsp.mod.readonly", colors.yellow, nil)
Group.new("@lsp.mod.defaultLibrary", nil, nil)

------------------------------------------------------------
-- Diagnostics
------------------------------------------------------------

Group.new("DiagnosticError", colors.rose, nil)
Group.new("DiagnosticWarn", colors.yellow, nil)
Group.new("DiagnosticInfo", colors.blue, nil)
Group.new("DiagnosticHint", colors.teal, nil)
Group.new("DiagnosticUnderlineError", colors.rose, nil, s.underline)
Group.new("DiagnosticUnderlineWarn", colors.yellow, nil, s.underline)
Group.new("DiagnosticUnderlineInfo", colors.blue, nil, s.underline)
Group.new("DiagnosticUnderlineHint", colors.teal, nil, s.underline)
Group.new("DiagnosticVirtualTextError", colors.rose, colors.black_panel)
Group.new("DiagnosticVirtualTextWarn", colors.yellow, colors.black_panel)
Group.new("DiagnosticVirtualTextInfo", colors.blue, colors.black_panel)
Group.new("DiagnosticVirtualTextHint", colors.teal, colors.black_panel)

Group.new("DiffAdd", colors.green, colors.black_soft)
Group.new("DiffChange", colors.yellow, colors.black_soft)
Group.new("DiffDelete", colors.rose, colors.black_soft)
Group.new("DiffText", colors.snow, colors.black_soft, s.bold)

Group.new("GitSignsAdd", colors.green, colors.black)
Group.new("GitSignsChange", colors.yellow, colors.black)
Group.new("GitSignsDelete", colors.rose, colors.black)

Group.new("TelescopeBorder", colors.black_border, colors.black_panel)
Group.new("TelescopeNormal", colors.white, colors.black_panel)
Group.new("TelescopeSelection", colors.snow, colors.black_soft)
Group.new("TelescopeMatching", colors.indigo, nil)

Group.new("NvimTreeNormal", colors.white, colors.black_panel)
Group.new("NvimTreeFolderIcon", colors.blue, nil)
Group.new("NvimTreeRootFolder", colors.gray_light, nil)

Group.new("IndentBlanklineChar", colors.black_border, nil)
Group.new("IndentBlanklineContextChar", colors.gray, nil)

------------------------------------------------------------
-- Env-agnostic: re-apply automatically when you flip background
------------------------------------------------------------
vim.api.nvim_create_augroup("NightsnowBgSwitch", { clear = true })
vim.api.nvim_create_autocmd("OptionSet", {
	group = "NightsnowBgSwitch",
	pattern = "background",
	callback = function()
		if vim.g.colors_name == "nightsnow" then
			vim.cmd.colorscheme("nightsnow")
		end
	end,
})
