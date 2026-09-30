-- Hearth — warm candlelit colorscheme, tuned for a 2200K display.
-- One main accent (amber/gold) shared with alacritty + tmux + zsh.
local M = {}

local P = {
	bg0    = "#14100A", -- canvas
	bg1    = "#1E1811", -- surface / floats
	bg2    = "#2A2115", -- raised / panels
	bg3    = "#3A2F1E", -- borders
	bg4    = "#342A1A", -- hover / cursorline
	bg5    = "#59492B", -- active panel / yank
	sel    = "#4A3B24", -- selection

	fg0    = "#F5EAD2", -- cream text
	fg1    = "#D6C7A2", -- dim toast text
	cm     = "#8F7E5C", -- comments / faint
	lne    = "#6E5E40", -- line numbers

	gold   = "#FFAF4D", -- MAIN ACCENT — keywords / control
	amber  = "#FFC875", -- bright gold
	ember  = "#EF8A3C", -- strings
	fire   = "#F04A4E", -- errors
	sun    = "#F7D24B", -- functions / methods
	moss   = "#A9CB58", -- types
	lagoon = "#4BC5AF", -- teal — preproc / include
	slate  = "#74B5E3", -- numbers / literals / fields
	plum   = "#C08BE0", -- builtin vars
	rose   = "#F58FA7", -- labels / special
}

local H = function(hi, opts)
	local set = {}
	for _, k in ipairs({ "fg", "bg", "sp" }) do
		if opts[k] then
			set[k] = opts[k]
		end
	end
	if opts.gui then
		set["bold"] = false
		set["italic"] = false
		set["underline"] = false
		for _, a in ipairs(vim.split(opts.gui, ",")) do
			set[a] = true
		end
	end
	vim.api.nvim_set_hl(0, hi, set)
end

local L = function(hi, target)
	vim.api.nvim_set_hl(0, hi, { link = target })
end

function M.apply()
	vim.o.background = "dark"
	vim.g.colors_name = "hearth"
	vim.g.hearth = P

	-- ── Base ───────────────────────────────────────────────────────────
	H("Normal",       { fg = P.fg0, bg = P.bg0 })
	H("NormalFloat",  { fg = P.fg0, bg = P.bg1 })
	H("NormalNC",     { fg = P.fg0, bg = P.bg0 })
	H("EndOfBuffer",  { fg = P.bg0 })
	H("ColorColumn",  { bg = P.bg2 })
	H("Conceal",      { fg = P.cm })
	H("Cursor",       { fg = P.bg0, bg = P.gold })
	H("lCursor",      { fg = P.bg0, bg = P.fg1 })
	H("CursorLine",   { bg = P.bg4 })
	H("CursorLineNr", { fg = P.gold, gui = "bold" })
	H("LineNr",       { fg = P.lne })
	H("SignColumn",   { fg = P.cm, bg = P.bg0 })
	H("FoldColumn",   { fg = P.cm, bg = P.bg0 })
	H("Folded",       { fg = P.cm, bg = P.bg2 })
	H("FoldMarker",   { fg = P.cm })
	H("VertSplit",    { fg = P.bg3, bg = P.bg0 })
	H("WinSeparator", { fg = P.bg3, bg = P.bg0 })
	H("StatusLine",   { fg = P.fg1, bg = P.bg1 })
	H("StatusLineNC", { fg = P.cm, bg = P.bg1 })
	H("TabLine",      { fg = P.fg1, bg = P.bg1 })
	H("TabLineSel",   { fg = P.bg0, bg = P.gold, gui = "bold" })
	H("TabLineFill",  { bg = P.bg1 })
	H("WinBar",       { fg = P.fg1, bg = P.bg0 })
	H("WinBarNC",     { fg = P.cm, bg = P.bg0 })
	H("MsgArea",      { fg = P.fg0 })
	H("MsgSeparator", { fg = P.bg3, bg = P.bg0 })

	-- ── Popup / completion ─────────────────────────────────────────────
	H("Pmenu",        { fg = P.fg0, bg = P.bg2 })
	H("PmenuSel",     { fg = P.bg0, bg = P.gold, gui = "bold" })
	H("PmenuSbar",    { bg = P.bg2 })
	H("PmenuThumb",   { bg = P.cm })
	H("FloatBorder",  { fg = P.bg3, bg = P.bg1 })
	H("FloatTitle",   { fg = P.bg0, bg = P.gold, gui = "bold" })

	-- ── Search / visual ────────────────────────────────────────────────
	H("Search",       { fg = P.bg0, bg = P.gold })
	H("CurSearch",    { fg = P.bg0, bg = P.amber })
	H("IncSearch",    { fg = P.bg0, bg = P.amber })
	H("Visual",       { fg = P.fg0, bg = P.sel })
	H("VisualNOS",    { fg = P.fg0, bg = P.sel })
	H("MatchParen",   { fg = P.bg0, bg = P.sun, gui = "bold" })

	-- ── Messages ───────────────────────────────────────────────────────
	H("Question",     { fg = P.lagoon, gui = "bold" })
	H("MoreMsg",      { fg = P.moss, gui = "bold" })
	H("ModeMsg",      { fg = P.slate, gui = "bold" })
	H("WarningMsg",   { fg = P.sun })
	H("ErrorMsg",     { fg = P.fire, gui = "bold" })
	H("Title",        { fg = P.gold, gui = "bold" })
	H("Directory",    { fg = P.lagoon })

	-- ── Syntax ────────────────────────────────────────────────────────
	H("Comment",        { fg = P.cm })
	H("SpecialComment", { fg = P.cm, gui = "italic" })
	H("Constant",       { fg = P.slate })
	H("String",         { fg = P.ember })
	H("Character",      { fg = P.ember })
	H("Number",         { fg = P.slate })
	H("Boolean",        { fg = P.slate })
	H("Float",          { fg = P.slate })
	H("Identifier",     { fg = P.fg0 })
	H("Function",       { fg = P.sun })
	H("Statement",      { fg = P.gold })
	H("Conditional",    { fg = P.gold })
	H("Repeat",         { fg = P.gold })
	H("Label",          { fg = P.rose })
	H("Operator",       { fg = P.fg1 })
	H("Keyword",        { fg = P.gold })
	H("Exception",      { fg = P.fire })
	H("PreProc",        { fg = P.lagoon })
	H("Include",        { fg = P.lagoon })
	H("Define",         { fg = P.lagoon })
	H("Macro",          { fg = P.gold })
	H("PreCondit",      { fg = P.lagoon })
	H("Type",           { fg = P.moss })
	H("StorageClass",   { fg = P.moss })
	H("Structure",      { fg = P.moss })
	H("Typedef",        { fg = P.moss })
	H("Special",        { fg = P.slate })
	H("SpecialChar",    { fg = P.slate })
	H("Delimiter",      { fg = P.fg1 })
	H("Tag",            { fg = P.gold })
	H("Error",          { fg = P.fire })
	H("Todo",           { fg = P.bg0, bg = P.sun, gui = "bold" })
	H("Underlined",     { fg = P.gold, gui = "underline" })
	H("NonText",        { fg = P.bg3 })
	H("SpecialKey",     { fg = P.bg3 })
	H("Whitespace",     { fg = P.bg3 })

	-- ── Diagnostics ────────────────────────────────────────────────────
	H("DiagnosticError",         { fg = P.fire })
	H("DiagnosticWarn",          { fg = P.sun })
	H("DiagnosticInfo",          { fg = P.slate })
	H("DiagnosticHint",          { fg = P.lagoon })
	H("DiagnosticOk",            { fg = P.moss })
	H("DiagnosticUnderlineError",{ sp = P.fire, gui = "underline" })
	H("DiagnosticUnderlineWarn", { sp = P.sun, gui = "underline" })
	H("DiagnosticUnderlineInfo", { sp = P.slate, gui = "underline" })
	H("DiagnosticUnderlineHint", { sp = P.lagoon, gui = "underline" })
	H("DiagnosticSignError",     { fg = P.fire, bg = P.bg0 })
	H("DiagnosticSignWarn",      { fg = P.sun, bg = P.bg0 })
	H("DiagnosticSignInfo",      { fg = P.slate, bg = P.bg0 })
	H("DiagnosticSignHint",      { fg = P.lagoon, bg = P.bg0 })
	H("DiagnosticVirtualTextError", { fg = "#C24A50" })
	H("DiagnosticVirtualTextWarn",  { fg = "#C9AC4A" })
	H("DiagnosticVirtualTextInfo",  { fg = "#8BBBE3" })
	H("DiagnosticVirtualTextHint",  { fg = "#57C7AE" })

	-- ── LSP ────────────────────────────────────────────────────────────
	H("LspReferenceText", { fg = P.fg0, bg = P.sel })
	H("LspReferenceRead", { fg = P.fg0, bg = P.sel })
	H("LspReferenceWrite",{ fg = P.fg0, bg = P.sel })
	H("LspCodeLens",      { fg = P.cm })
	H("LspCodeLensSeparator", { fg = P.bg3 })
	H("LspInlayHint",     { fg = P.cm, bg = P.bg1 })
	H("LspSignatureActiveParameter", { fg = P.bg0, bg = P.gold, gui = "bold" })

	-- ── Git / diff ─────────────────────────────────────────────────────
	H("GitSignsAdd",         { fg = P.moss })
	H("GitSignsChange",      { fg = P.sun })
	H("GitSignsDelete",      { fg = P.fire })
	H("GitSignsAddPreview",  { fg = P.moss })
	H("GitSignsChangePreview",{ fg = P.sun })
	H("GitSignsAddLn",       { fg = P.moss })
	H("GitSignsChangeLn",    { fg = P.sun })
	H("GitSignsDeleteLn",    { fg = P.fire })
	H("DiffAdd",    { fg = P.moss, bg = P.bg2 })
	H("DiffChange", { fg = P.sun, bg = P.bg2 })
	H("DiffDelete", { fg = P.fire, bg = P.bg2 })
	H("DiffText",   { fg = P.bg0, bg = P.amber })
	H("added",      { fg = P.moss })
	H("changed",    { fg = P.sun })
	H("removed",    { fg = P.fire })

	-- ── Quickfix / others ──────────────────────────────────────────────
	H("QuickFixLine", { bg = P.sel, gui = "bold" })
	H("qfLineNr",     { fg = P.gold })
	H("TermCursor",   { fg = P.bg0, bg = P.gold })

	-- ── Treesitter ─────────────────────────────────────────────────────
	H("@annotation",        { fg = P.lagoon, gui = "italic" })
	H("@attribute",         { fg = P.rose })
	H("@boolean",           { fg = P.slate })
	H("@character",         { fg = P.ember })
	H("@character.special", { fg = P.slate })
	L("@comment", "Comment")
	H("@comment.note",      { fg = P.cm })
	H("@comment.todo",      { fg = P.bg0, bg = P.sun, gui = "bold" })
	H("@comment.error",     { fg = P.fire, gui = "bold" })
	H("@comment.warning",   { fg = P.sun, gui = "bold" })
	H("@conditional",       { fg = P.gold })
	H("@constant",          { fg = P.slate })
	H("@constant.builtin",  { fg = P.plum })
	H("@constant.macro",    { fg = P.gold })
	H("@constructor",       { fg = P.moss })
	H("@debug",             { fg = P.fire })
	H("@define",            { fg = P.lagoon })
	H("@error",             { fg = P.fire })
	H("@exception",         { fg = P.fire })
	H("@field",             { fg = P.slate })
	H("@float",             { fg = P.slate })
	H("@function",          { fg = P.sun })
	H("@function.builtin",  { fg = P.sun, gui = "bold" })
	H("@function.call",     { fg = P.sun })
	H("@function.macro",    { fg = P.gold })
	H("@keyword",           { fg = P.gold })
	H("@keyword.function",  { fg = P.sun })
	H("@keyword.import",    { fg = P.lagoon })
	H("@keyword.operator",  { fg = P.gold })
	H("@keyword.return",    { fg = P.gold })
	H("@label",             { fg = P.rose })
	H("@macro",             { fg = P.gold })
	H("@method",            { fg = P.sun })
	H("@method.call",       { fg = P.sun })
	H("@namespace",         { fg = P.slate })
	H("@number",            { fg = P.slate })
	H("@operator",          { fg = P.fg1 })
	H("@parameter",         { fg = P.fg1 })
	H("@parameter.reference",{ fg = P.fg1 })
	H("@property",          { fg = P.slate })
	H("@punctuation.bracket",   { fg = P.fg1 })
	H("@punctuation.delimiter", { fg = P.fg1 })
	H("@punctuation.special",   { fg = P.slate })
	H("@repeat",            { fg = P.gold })
	H("@storageclass",      { fg = P.moss })
	H("@string",            { fg = P.ember })
	H("@string.documentation",  { fg = P.ember, gui = "italic" })
	H("@string.escape",     { fg = P.gold })
	H("@string.regexp",     { fg = P.moss })
	H("@string.special",    { fg = P.slate })
	H("@symbol",            { fg = P.slate })
	H("@tag",               { fg = P.gold })
	H("@tag.attribute",     { fg = P.rose })
	H("@tag.delimiter",     { fg = P.cm })
	H("@text",              { fg = P.fg0 })
	H("@text.danger",       { fg = P.fire })
	H("@text.warning",      { fg = P.sun })
	H("@text.note",         { fg = P.lagoon })
	H("@text.error",        { fg = P.fire })
	H("@text.literal",      { fg = P.ember })
	H("@text.math",         { fg = P.slate })
	H("@text.reference",    { fg = P.gold })
	H("@text.title",        { fg = P.gold, gui = "bold" })
	H("@text.environment",  { fg = P.moss })
	H("@text.emphasis",     { fg = P.rose, gui = "italic" })
	H("@text.strong",       { fg = P.fg0, gui = "bold" })
	H("@text.strike",       { fg = P.cm, gui = "underline" })
	H("@text.underline",    { gui = "underline" })
	H("@text.uri",          { fg = P.lagoon, gui = "underline" })
	H("@type",              { fg = P.moss })
	H("@type.builtin",      { fg = P.moss, gui = "bold" })
	H("@type.definition",   { fg = P.moss })
	H("@type.qualifier",    { fg = P.gold })
	H("@variable",          { fg = P.fg0 })
	H("@variable.builtin",  { fg = P.plum })
	H("@variable.parameter",{ fg = P.fg1 })

	-- ── Telescope ──────────────────────────────────────────────────────
	H("TelescopePromptNormal",   { fg = P.fg0, bg = P.bg0 })
	H("TelescopePromptBorder",   { fg = P.bg3, bg = P.bg0 })
	H("TelescopePromptTitle",    { fg = P.bg0, bg = P.gold, gui = "bold" })
	H("TelescopePromptPrefix",   { fg = P.amber })
	H("TelescopeResultsNormal",  { fg = P.fg0, bg = P.bg0 })
	H("TelescopeResultsBorder",  { fg = P.bg3, bg = P.bg0 })
	H("TelescopeResultsTitle",   { fg = P.cm, bg = P.bg0 })
	H("TelescopePreviewNormal",  { fg = P.fg0, bg = P.bg0 })
	H("TelescopePreviewBorder",  { fg = P.bg3, bg = P.bg0 })
	H("TelescopePreviewTitle",   { fg = P.bg0, bg = P.moss, gui = "bold" })
	H("TelescopeSelection",      { fg = P.fg0, bg = P.sel })
	H("TelescopeSelectionCaret", { fg = P.gold })
	H("TelescopeMultiSelection", { fg = P.gold })
	H("TelescopeMatching",       { fg = P.gold, gui = "bold" })

	-- ── nvim-tree ──────────────────────────────────────────────────────
	H("NvimTreeNormal",          { fg = P.fg0, bg = P.bg0 })
	H("NvimTreeNormalNC",        { fg = P.fg0, bg = P.bg0 })
	H("NvimTreeEmptyFolderName", { fg = P.cm })
	H("NvimTreeFolderIcon",      { fg = P.slate })
	H("NvimTreeFolderName",      { fg = P.slate })
	H("NvimTreeOpenedFile",      { fg = P.gold, gui = "bold" })
	H("NvimTreeIndentMarker",    { fg = P.bg3 })
	H("NvimTreeRootFolder",      { fg = P.gold, gui = "bold" })
	H("NvimTreeGitDirty",        { fg = P.sun })
	H("NvimTreeGitStaged",       { fg = P.moss })
	H("NvimTreeGitNew",          { fg = P.moss })
	H("NvimTreeGitDeleted",      { fg = P.fire })
	H("NvimTreeGitRenamed",      { fg = P.lagoon })
	H("NvimTreeGitIgnored",      { fg = P.cm })
	H("NvimTreeSymlink",         { fg = P.rose })

	-- ── indent-blankline / flash / misc plugins ────────────────────────
	H("IblIndent",  { fg = P.bg3 })
	H("IblScope",   { fg = P.slate })
	H("IndentBlanklineChar", { fg = P.bg3 })
	L("IndentBlanklineContextStart", "IblScope")
	L("IndentBlanklineContextChar", "IblScope")
	H("FlashMatch",     { fg = P.gold, gui = "bold" })
	H("FlashCurrent",   { fg = P.bg0, bg = P.gold, gui = "bold" })
	H("FlashLabel",     { fg = P.bg0, bg = P.amber, gui = "bold" })
	H("FlashBackdrop",  { fg = P.cm })
	H("YankHighlight",  { bg = P.bg5 })
	H("HighlightColorsVirtual", { fg = P.gold, bg = "NONE", gui = "bold" })
	H("WhichKey",               { fg = P.gold })
	H("WhichKeyGroup",          { fg = P.slate })
	H("WhichKeySeparator",      { fg = P.cm })
	H("WhichKeyDesc",           { fg = P.fg1 })
	H("WinPickCursorLine",      { bg = P.bg4 })
	H("TroubleNormalFloat",     { fg = P.fg0, bg = P.bg1 })
	H("TroubleText",            { fg = P.fg0 })

	-- ── alpha dashboard ────────────────────────────────────────────────
	H("AlphaHeader",          { fg = P.gold })
	H("AlphaHeaderHighlight", { fg = P.fg0, gui = "bold" })
	H("AlphaFooter",          { fg = P.cm })
	H("AlphaButtons",         { fg = P.fg1 })
	H("AlphaShortcut",        { fg = P.gold })
	H("AlphaKeyPrefix",       { fg = P.rose, gui = "bold" })
	H("AlphaMru",             { fg = P.gold, gui = "bold" })
	H("AlphaMruFilename",     { fg = P.fg1 })
	H("AlphaPrompt",          { fg = P.lagoon })
	H("AlphaQuote",           { fg = P.cm })

	-- ── Spell ──────────────────────────────────────────────────────────
	H("SpellBad",   { sp = P.fire, gui = "underline" })
	H("SpellCap",   { sp = P.sun, gui = "underline" })
	H("SpellLocal", { sp = P.lagoon, gui = "underline" })
	H("SpellRare",  { sp = P.plum, gui = "underline" })
end

return M