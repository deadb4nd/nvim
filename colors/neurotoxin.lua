local M = {}

-- Midnight Operator - Professional security researcher aesthetic
-- True black background with muted, intentional colors
local colors = {
	-- Background colors
	bg = "#000000",        -- pure black
	bg_dark = "#000000",   -- pure black
	bg_light = "#1a1a1a",  -- subtle elevation
	bg_highlight = "#252525", -- selections/highlights

	-- Foreground colors
	fg = "#c0caf5",   -- tokyo night inspired blue-white
	fg_dark = "#9aa5ce", -- dimmed text
	fg_dim = "#565f89", -- comments/subtle

	-- Core colors - muted and professional
	blue = "#7aa2f7", -- tokyo signature blue, slightly desaturated
	cyan = "#7dcfff", -- cyan for functions
	teal = "#1abc9c", -- professional teal for strings
	green = "#73daca", -- muted seafoam for success/additions
	yellow = "#e0af68", -- desaturated gold for warnings
	orange = "#ff9e64", -- soft orange for numbers/constants
	red = "#f7768e",  -- professional red for errors
	magenta = "#bb9af7", -- muted purple for special

	-- Neutral colors
	gray = "#3b4261",
	gray_light = "#545c7e",
	gray_dark = "#1f2335",
}

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "midnight-operator"

local function hi(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- Core syntax highlighting
hi("Normal", { fg = colors.fg, bg = colors.bg })
hi("Comment", { fg = colors.fg_dim, italic = true })
hi("Constant", { fg = colors.orange })
hi("String", { fg = colors.teal })
hi("Character", { fg = colors.teal })
hi("Number", { fg = colors.orange })
hi("Boolean", { fg = colors.orange })
hi("Float", { fg = colors.orange })
hi("Identifier", { fg = colors.fg })
hi("Function", { fg = colors.cyan })

-- Keywords and control flow
hi("Statement", { fg = colors.magenta })
hi("Conditional", { fg = colors.magenta })
hi("Repeat", { fg = colors.magenta })
hi("Label", { fg = colors.magenta })
hi("Operator", { fg = colors.cyan })
hi("Keyword", { fg = colors.magenta })
hi("Exception", { fg = colors.magenta })

hi("PreProc", { fg = colors.magenta })
hi("Include", { fg = colors.magenta })
hi("Define", { fg = colors.magenta })
hi("Macro", { fg = colors.cyan })
hi("PreCondit", { fg = colors.magenta })
hi("Type", { fg = colors.blue })
hi("StorageClass", { fg = colors.blue })
hi("Structure", { fg = colors.blue })
hi("Typedef", { fg = colors.blue })
hi("Special", { fg = colors.blue })
hi("SpecialChar", { fg = colors.red })
hi("Tag", { fg = colors.blue })
hi("Delimiter", { fg = colors.fg_dark })
hi("SpecialComment", { fg = colors.gray_light })
hi("Debug", { fg = colors.yellow })
hi("Underlined", { fg = colors.cyan, underline = true })
hi("Error", { fg = colors.red, bold = true })
hi("Todo", { fg = colors.bg, bg = colors.yellow, bold = true })

-- UI Elements - minimal and clean
hi("Cursor", { fg = colors.bg, bg = colors.fg })
hi("CursorLine", { bg = colors.bg_light })
hi("CursorColumn", { bg = colors.bg_light })
hi("ColorColumn", { bg = colors.bg_light })
hi("LineNr", { fg = colors.gray })
hi("CursorLineNr", { fg = colors.blue })
hi("VertSplit", { fg = colors.gray_dark, bg = colors.bg })
hi("MatchParen", { fg = colors.orange, bg = colors.gray_dark, bold = true })
hi("StatusLine", { fg = colors.fg, bg = colors.bg_light })
hi("StatusLineNC", { fg = colors.fg_dim, bg = colors.bg_light })
hi("Pmenu", { fg = colors.fg, bg = colors.bg_light })
hi("PmenuSel", { fg = colors.bg, bg = colors.blue })
hi("PmenuSbar", { bg = colors.gray_dark })
hi("PmenuThumb", { bg = colors.gray })
hi("TabLine", { fg = colors.fg_dim, bg = colors.bg_light })
hi("TabLineSel", { fg = colors.blue, bg = colors.bg, bold = true })
hi("TabLineFill", { fg = colors.fg_dim, bg = colors.bg_light })
hi("Title", { fg = colors.cyan, bold = true })
hi("Visual", { bg = colors.bg_highlight })
hi("Search", { fg = colors.bg, bg = colors.yellow })
hi("IncSearch", { fg = colors.bg, bg = colors.orange })
hi("WildMenu", { fg = colors.bg, bg = colors.blue })
hi("Folded", { fg = colors.gray_light, bg = colors.bg_light })
hi("FoldColumn", { fg = colors.gray, bg = colors.bg })
hi("SignColumn", { fg = colors.gray, bg = colors.bg })
hi("Directory", { fg = colors.cyan })
hi("SpecialKey", { fg = colors.gray })
hi("NonText", { fg = colors.gray_dark })
hi("ModeMsg", { fg = colors.green })
hi("MoreMsg", { fg = colors.green })
hi("Question", { fg = colors.cyan })
hi("WarningMsg", { fg = colors.yellow })
hi("ErrorMsg", { fg = colors.red })

-- Treesitter
hi("@comment", { link = "Comment" })
hi("@constant", { fg = colors.orange })
hi("@constant.builtin", { fg = colors.orange })
hi("@string", { fg = colors.teal })
hi("@string.escape", { fg = colors.magenta })
hi("@character", { fg = colors.teal })
hi("@number", { fg = colors.orange })
hi("@boolean", { fg = colors.orange })
hi("@float", { fg = colors.orange })
hi("@function", { fg = colors.cyan })
hi("@function.builtin", { fg = colors.cyan })
hi("@function.macro", { fg = colors.magenta })
hi("@parameter", { fg = colors.fg_dark })
hi("@method", { fg = colors.cyan })
hi("@field", { fg = colors.fg })
hi("@property", { fg = colors.fg })
hi("@constructor", { fg = colors.blue })
hi("@conditional", { fg = colors.magenta })
hi("@repeat", { fg = colors.magenta })
hi("@label", { fg = colors.blue })
hi("@operator", { fg = colors.cyan })
hi("@keyword", { fg = colors.magenta })
hi("@exception", { fg = colors.magenta })
hi("@keyword.function", { fg = colors.magenta })
hi("@keyword.operator", { fg = colors.cyan })
hi("@keyword.return", { fg = colors.magenta })
hi("@type", { fg = colors.blue })
hi("@type.builtin", { fg = colors.blue })
hi("@include", { fg = colors.magenta })
hi("@variable", { fg = colors.fg })
hi("@variable.builtin", { fg = colors.red })
hi("@text", { fg = colors.fg })
hi("@text.strong", { bold = true })
hi("@text.emphasis", { italic = true })
hi("@text.underline", { underline = true })
hi("@text.title", { fg = colors.cyan, bold = true })
hi("@text.uri", { fg = colors.cyan, underline = true })
hi("@tag", { fg = colors.red })
hi("@tag.attribute", { fg = colors.blue })
hi("@punctuation", { fg = colors.fg_dark })
hi("@punctuation.bracket", { fg = colors.fg_dark })
hi("@punctuation.delimiter", { fg = colors.fg_dark })

-- LSP Diagnostics
hi("DiagnosticError", { fg = colors.red })
hi("DiagnosticWarn", { fg = colors.yellow })
hi("DiagnosticInfo", { fg = colors.cyan })
hi("DiagnosticHint", { fg = colors.teal })
hi("DiagnosticUnderlineError", { sp = colors.red, undercurl = true })
hi("DiagnosticUnderlineWarn", { sp = colors.yellow, undercurl = true })
hi("DiagnosticUnderlineInfo", { sp = colors.cyan, undercurl = true })
hi("DiagnosticUnderlineHint", { sp = colors.teal, undercurl = true })

-- Git signs
hi("GitSignsAdd", { fg = colors.green })
hi("GitSignsChange", { fg = colors.blue })
hi("GitSignsDelete", { fg = colors.red })

-- Export palette
M.palette = colors
return M
