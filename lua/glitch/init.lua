local p = require("glitch.palette")

local M = {}

function M.setup()
	vim.cmd("hi clear")
	if vim.fn.exists("syntax_on") then
		vim.cmd("syntax reset")
	end

	vim.o.termguicolors = true
	vim.g.colors_name = "glitch"
	vim.o.background = "dark"

	local hl = function(group, opts)
		vim.api.nvim_set_hl(0, group, opts)
	end

	-- ── editor ui ──────────────────────────────────────
	hl("Normal", { fg = p.fg, bg = p.bg })
	hl("NormalFloat", { fg = p.fg, bg = p.bg_float })
	hl("NormalNC", { fg = p.fg, bg = p.bg })
	hl("FloatBorder", { fg = p.cy, bg = p.bg_float })
	hl("FloatTitle", { fg = p.cy, bg = p.bg_float, bold = true })

	hl("Cursor", { fg = p.bg, bg = p.cy })
	hl("CursorLine", { bg = p.bg_alt })
	hl("CursorLineNr", { fg = p.cy, bold = true })
	hl("CursorColumn", { bg = p.bg_alt })

	hl("LineNr", { fg = p.fg_gutter })
	hl("SignColumn", { fg = p.fg_gutter, bg = p.bg })
	hl("ColorColumn", { bg = p.bg_alt })

	hl("VertSplit", { fg = p.line })
	hl("WinSeparator", { fg = p.line })

	hl("Visual", { bg = p.bg_visual })
	hl("VisualNOS", { bg = p.bg_visual })

	hl("Search", { fg = p.bg, bg = p.ye, bold = true })
	hl("IncSearch", { fg = p.bg, bg = p.or_, bold = true })
	hl("CurSearch", { fg = p.bg, bg = p.pk, bold = true })

	hl("Pmenu", { fg = p.fg, bg = p.bg_alt })
	hl("PmenuSel", { fg = p.bg, bg = p.cy, bold = true })
	hl("PmenuSbar", { bg = p.bg_alt })
	hl("PmenuThumb", { bg = p.line })

	hl("StatusLine", { fg = p.fg, bg = p.bg_alt })
	hl("StatusLineNC", { fg = p.comment, bg = p.bg_alt })
	hl("TabLine", { fg = p.comment, bg = p.bg_alt })
	hl("TabLineSel", { fg = p.bg, bg = p.cy, bold = true })
	hl("TabLineFill", { bg = p.bg })

	hl("Directory", { fg = p.cy })
	hl("Title", { fg = p.cy, bold = true })
	hl("ErrorMsg", { fg = p.rd, bold = true })
	hl("WarningMsg", { fg = p.or_, bold = true })
	hl("MoreMsg", { fg = p.gr })
	hl("Question", { fg = p.gr })
	hl("ModeMsg", { fg = p.fg_dim })

	hl("MatchParen", { fg = p.pk, bold = true, underline = true })
	hl("NonText", { fg = p.fg_gutter })
	hl("Whitespace", { fg = p.fg_gutter })
	hl("SpecialKey", { fg = p.comment })
	hl("Folded", { fg = p.comment, bg = p.bg_alt, italic = true })
	hl("FoldColumn", { fg = p.fg_gutter, bg = p.bg })

	hl("WinBar", { fg = p.fg_dim, bg = p.bg })
	hl("WinBarNC", { fg = p.comment, bg = p.bg })

	-- ── syntax ─────────────────────────────────────────
	hl("Comment", { fg = p.comment, italic = true })

	hl("Constant", { fg = p.mg })
	hl("String", { fg = p.ye })
	hl("Character", { fg = p.ye })
	hl("Number", { fg = p.mg })
	hl("Boolean", { fg = p.mg, bold = true })
	hl("Float", { fg = p.mg })

	hl("Identifier", { fg = p.fg })
	hl("Function", { fg = p.gr, bold = true })

	hl("Statement", { fg = p.pk, bold = true })
	hl("Conditional", { fg = p.pk })
	hl("Repeat", { fg = p.pk })
	hl("Label", { fg = p.pk })
	hl("Operator", { fg = p.cy })
	hl("Keyword", { fg = p.pk, italic = true })
	hl("Exception", { fg = p.rd, bold = true })

	hl("PreProc", { fg = p.cy })
	hl("Include", { fg = p.cy })
	hl("Define", { fg = p.cy })
	hl("Macro", { fg = p.cy })
	hl("PreCondit", { fg = p.cy })

	hl("Type", { fg = p.cy, italic = true })
	hl("StorageClass", { fg = p.cy })
	hl("Structure", { fg = p.cy })
	hl("Typedef", { fg = p.cy })

	hl("Special", { fg = p.or_ })
	hl("SpecialChar", { fg = p.or_ })
	hl("Tag", { fg = p.pk })
	hl("Delimiter", { fg = p.fg_dim })
	hl("SpecialComment", { fg = p.comment, bold = true })
	hl("Debug", { fg = p.rd })

	hl("Underlined", { underline = true })
	hl("Ignore", { fg = p.fg_gutter })
	hl("Error", { fg = p.rd, bold = true })
	hl("Todo", { fg = p.bg, bg = p.ye, bold = true })

	-- ── diagnostics ────────────────────────────────────
	hl("DiagnosticError", { fg = p.rd })
	hl("DiagnosticWarn", { fg = p.or_ })
	hl("DiagnosticInfo", { fg = p.cy })
	hl("DiagnosticHint", { fg = p.gr })
	hl("DiagnosticOk", { fg = p.gr })

	hl("DiagnosticUnderlineError", { undercurl = true, sp = p.rd })
	hl("DiagnosticUnderlineWarn", { undercurl = true, sp = p.or_ })
	hl("DiagnosticUnderlineInfo", { undercurl = true, sp = p.cy })
	hl("DiagnosticUnderlineHint", { undercurl = true, sp = p.gr })

	hl("DiagnosticVirtualTextError", { fg = p.rd, bg = p.bg_alt })
	hl("DiagnosticVirtualTextWarn", { fg = p.or_, bg = p.bg_alt })
	hl("DiagnosticVirtualTextInfo", { fg = p.cy, bg = p.bg_alt })
	hl("DiagnosticVirtualTextHint", { fg = p.gr, bg = p.bg_alt })

	-- ── lsp ────────────────────────────────────────────
	hl("LspReferenceText", { bg = p.bg_alt })
	hl("LspReferenceRead", { bg = p.bg_alt })
	hl("LspReferenceWrite", { bg = p.bg_alt, underline = true })
	hl("LspInlayHint", { fg = p.comment, bg = p.bg_alt, italic = true })
	hl("LspSignatureActiveParameter", { fg = p.ye, bold = true })

	-- ── git / diff ─────────────────────────────────────
	hl("DiffAdd", { fg = p.gr, bg = p.none })
	hl("DiffChange", { fg = p.ye, bg = p.none })
	hl("DiffDelete", { fg = p.rd, bg = p.none })
	hl("DiffText", { fg = p.cy, bg = p.none, bold = true })

	hl("GitSignsAdd", { fg = p.gr })
	hl("GitSignsChange", { fg = p.ye })
	hl("GitSignsDelete", { fg = p.rd })

	-- ── treesitter (modern groups) ─────────────────────
	hl("@variable", { fg = p.fg })
	hl("@variable.builtin", { fg = p.pk, italic = true })
	hl("@variable.parameter", { fg = p.fg_dim })
	hl("@constant", { fg = p.mg })
	hl("@constant.builtin", { fg = p.mg, bold = true })
	hl("@string", { fg = p.ye })
	hl("@string.escape", { fg = p.pk })
	hl("@number", { fg = p.mg })
	hl("@boolean", { fg = p.mg, bold = true })

	hl("@function", { fg = p.gr, bold = true })
	hl("@function.builtin", { fg = p.gr })
	hl("@function.call", { fg = p.gr })
	hl("@method", { fg = p.gr })
	hl("@method.call", { fg = p.gr })
	hl("@constructor", { fg = p.cy })

	hl("@keyword", { fg = p.pk, italic = true })
	hl("@keyword.function", { fg = p.pk, italic = true })
	hl("@keyword.return", { fg = p.pk, bold = true })
	hl("@conditional", { fg = p.pk })
	hl("@repeat", { fg = p.pk })

	hl("@type", { fg = p.cy, italic = true })
	hl("@type.builtin", { fg = p.cy })
	hl("@attribute", { fg = p.or_ })
	hl("@property", { fg = p.fg_dim })
	hl("@field", { fg = p.fg_dim })
	hl("@namespace", { fg = p.cy })

	hl("@punctuation.delimiter", { fg = p.fg_dim })
	hl("@punctuation.bracket", { fg = p.fg_dim })
	hl("@punctuation.special", { fg = p.pk })

	hl("@comment", { fg = p.comment, italic = true })
	hl("@tag", { fg = p.pk })
	hl("@tag.attribute", { fg = p.gr, italic = true })
	hl("@tag.delimiter", { fg = p.fg_dim })

	-- ── telescope / nvim-tree (common plugins) ─────────
	hl("TelescopeBorder", { fg = p.cy })
	hl("TelescopePromptBorder", { fg = p.cy })
	hl("TelescopeSelection", { bg = p.bg_alt, fg = p.cy, bold = true })
	hl("TelescopeMatching", { fg = p.pk, bold = true })

	hl("NvimTreeNormal", { fg = p.fg, bg = p.bg_alt })
	hl("NvimTreeFolderIcon", { fg = p.cy })
	hl("NvimTreeFolderName", { fg = p.cy })
	hl("NvimTreeOpenedFolderName", { fg = p.cy, bold = true })
	hl("NvimTreeRootFolder", { fg = p.pk, bold = true })
	hl("NvimTreeIndentMarker", { fg = p.fg_gutter })
	hl("NvimTreeGitDirty", { fg = p.ye })
	hl("NvimTreeGitNew", { fg = p.gr })
	hl("NvimTreeGitDeleted", { fg = p.rd })

	-- ── which-key / noice / misc popups ────────────────
	hl("WhichKey", { fg = p.cy, bold = true })
	hl("WhichKeyGroup", { fg = p.mg })
	hl("WhichKeyDesc", { fg = p.fg })
	hl("WhichKeySeparator", { fg = p.comment })
end

return M
