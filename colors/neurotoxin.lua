local M = {}

-- ─── Palette (exact hex values from Zed JSON) ─────────────────────────────────
local c = {
	-- Backgrounds
	bg = "#202231", -- editor.background / status_bar / tab_bar / panel
	bg_surface = "#272938", -- elevated_surface / surface / toolbar / tab.active
	bg_hover = "#313342", -- element.hover
	bg_active = "#363847", -- terminal.ansi.black / hint syntax background

	-- Foreground
	fg = "#dee0ef", -- text / editor.foreground
	fg_muted = "#9a9cab", -- text.muted
	fg_dim = "#6b6d7c", -- text.placeholder / line_number

	-- Syntax colors (taken directly from "syntax" block in JSON)
	rose = "#d6b4b4", -- function / number / boolean / string.escape / link_text / border.selected / text.accent
	salmon = "#d1918f", -- error / deleted / title
	teal = "#709bbd", -- keyword / constant / operator / label / preproc / string.special / punctuation.list_marker
	blue = "#a0b6e8", -- constructor / enum / tag / type / variant / lifetime / renamed / accent[0]
	lavender = "#a392dc", -- string / string.regex / text.literal / link_uri / terminal.magenta
	sage = "#82ad9a", -- created / success / terminal.green
	slate = "#6b6d7c", -- punctuation / hidden / ignored / unreachable
	gold = "#c9a874", -- conflict / modified / warning / terminal.yellow
	param_cyan = "#aac9d4", -- variable.parameter
	hint_fg = "#7e8190", -- hint foreground
	predictive = "#5f6170", -- predictive

	-- Comment
	comment = "#8d8f9e",
}

-- ─── Bootstrap ────────────────────────────────────────────────────────────────
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "serendipity-sunset"

local function hi(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- ─── Core / Legacy Syntax ─────────────────────────────────────────────────────
-- These back-fill for languages without Treesitter parsers installed.
hi("Normal", { fg = c.fg, bg = c.bg })
hi("Comment", { fg = c.comment, italic = true })
hi("Constant", { fg = c.teal }) -- constant → teal
hi("String", { fg = c.lavender }) -- string   → lavender
hi("Character", { fg = c.lavender })
hi("Number", { fg = c.rose }) -- number   → rose
hi("Boolean", { fg = c.rose }) -- boolean  → rose
hi("Float", { fg = c.rose })
hi("Identifier", { fg = c.fg, italic = true })
hi("Function", { fg = c.rose, italic = true }) -- function → rose italic

hi("Statement", { fg = c.teal })
hi("Conditional", { fg = c.teal })
hi("Repeat", { fg = c.teal })
hi("Label", { fg = c.teal }) -- label    → teal
hi("Operator", { fg = c.teal }) -- operator → teal
hi("Keyword", { fg = c.teal }) -- keyword  → teal
hi("Exception", { fg = c.teal })

hi("PreProc", { fg = c.teal }) -- preproc  → teal
hi("Include", { fg = c.teal })
hi("Define", { fg = c.teal })
hi("Macro", { fg = c.teal })
hi("PreCondit", { fg = c.teal })

hi("Type", { fg = c.blue }) -- type     → blue
hi("StorageClass", { fg = c.blue })
hi("Structure", { fg = c.blue })
hi("Typedef", { fg = c.blue })

hi("Special", { fg = c.blue })
hi("SpecialChar", { fg = c.rose }) -- string.escape → rose
hi("Tag", { fg = c.blue }) -- tag      → blue
hi("Delimiter", { fg = c.slate }) -- punctuation → slate
hi("SpecialComment", { fg = c.fg_muted })
hi("Debug", { fg = c.gold })
hi("Underlined", { fg = c.teal, underline = true })
hi("Error", { fg = c.salmon, bold = true })
hi("Todo", { fg = c.bg, bg = c.gold, bold = true })

-- ─── UI Elements ──────────────────────────────────────────────────────────────
-- All bg values are pre-blended against #202231 (Neovim has no alpha support).
hi("Cursor", { fg = c.bg, bg = c.fg })
hi("CursorLine", { bg = "#282a38" }) -- editor.active_line.background (#6b6d7c @15%)
hi("CursorColumn", { bg = "#282a38" })
hi("ColorColumn", { bg = "#282a38" })
hi("LineNr", { fg = c.fg_dim })
hi("CursorLineNr", { fg = c.fg })
hi("VertSplit", { fg = "#2a2c3a", bg = c.bg })
hi("WinSeparator", { fg = "#2a2c3a", bg = c.bg })
hi("MatchParen", { fg = c.rose, bg = c.bg_surface, bold = true })
hi("StatusLine", { fg = c.fg, bg = c.bg })
hi("StatusLineNC", { fg = c.fg_muted, bg = c.bg })

hi("Pmenu", { fg = c.fg, bg = c.bg_surface })
hi("PmenuSel", { fg = c.bg, bg = c.blue })
hi("PmenuSbar", { bg = c.bg })
hi("PmenuThumb", { bg = "#3c3e4d" }) -- #6b6d7c @33%

hi("TabLine", { fg = c.fg_muted, bg = c.bg })
hi("TabLineSel", { fg = c.fg, bg = c.bg_surface, bold = true })
hi("TabLineFill", { fg = c.fg_muted, bg = c.bg })

hi("Title", { fg = c.salmon }) -- title → salmon
hi("Visual", { bg = "#302d35" }) -- rose @20%
hi("Search", { bg = "#2d3245" }) -- blue @25% (search.match_background)
hi("IncSearch", { fg = c.bg, bg = c.blue })
hi("CurSearch", { fg = c.bg, bg = c.blue })
hi("WildMenu", { fg = c.bg, bg = c.blue })

hi("Folded", { fg = c.fg_muted, bg = c.bg_surface })
hi("FoldColumn", { fg = c.slate, bg = c.bg })
hi("SignColumn", { fg = c.slate, bg = c.bg })
hi("Directory", { fg = c.blue })
hi("SpecialKey", { fg = c.slate })
hi("NonText", { fg = c.slate })
hi("Whitespace", { fg = "#2e303f" }) -- editor.invisible blended
hi("ModeMsg", { fg = c.sage })
hi("MoreMsg", { fg = c.sage })
hi("Question", { fg = c.teal })
hi("WarningMsg", { fg = c.gold })
hi("ErrorMsg", { fg = c.salmon })

hi("NormalFloat", { fg = c.fg, bg = c.bg_surface })
hi("FloatBorder", { fg = "#3d3f50", bg = c.bg_surface }) -- border blended
hi("FloatTitle", { fg = c.fg, bg = c.bg_surface, bold = true })

-- Scrollbar
hi("ScrollbarThumb", { bg = "#3c3e4d" })
hi("ScrollbarThumbHover", { bg = "#484a5a" })

-- ─── Treesitter (all capture names from nvim-treesitter 0.9+ spec) ────────────

-- Comments
hi("@comment", { fg = c.comment, italic = true })
hi("@comment.documentation", { fg = c.comment, italic = true })

-- Literals
hi("@string", { fg = c.lavender }) -- string → lavender
hi("@string.escape", { fg = c.rose }) -- string.escape → rose
hi("@string.regex", { fg = c.lavender }) -- string.regex → lavender
hi("@string.special", { fg = c.teal }) -- string.special → teal
hi("@string.special.symbol", { fg = c.teal })
hi("@string.special.url", { fg = c.lavender, underline = true })
hi("@character", { fg = c.lavender })
hi("@character.special", { fg = c.rose })
hi("@number", { fg = c.rose }) -- number → rose
hi("@number.float", { fg = c.rose })
hi("@boolean", { fg = c.rose }) -- boolean → rose
hi("@float", { fg = c.rose })

-- Functions
hi("@function", { fg = c.rose, italic = true }) -- function → rose italic
hi("@function.builtin", { fg = c.rose, italic = true })
hi("@function.macro", { fg = c.rose, italic = true })
hi("@function.method", { fg = c.rose, italic = true }) -- function.method → rose italic
hi("@function.method.call", { fg = c.rose, italic = true })
hi("@function.call", { fg = c.rose, italic = true })
hi("@constructor", { fg = c.blue }) -- constructor → blue

-- Variables
hi("@variable", { fg = c.fg, italic = true }) -- variable → fg italic
hi("@variable.builtin", { fg = c.fg, italic = true }) -- variable.special → fg italic
hi("@variable.parameter", { fg = c.param_cyan, italic = true }) -- variable.parameter → param_cyan italic
hi("@variable.member", { fg = c.fg, italic = true }) -- property → fg italic

-- Keywords
hi("@keyword", { fg = c.teal }) -- keyword → teal
hi("@keyword.function", { fg = c.teal })
hi("@keyword.operator", { fg = c.teal })
hi("@keyword.return", { fg = c.teal })
hi("@keyword.import", { fg = c.teal })
hi("@keyword.conditional", { fg = c.teal })
hi("@keyword.repeat", { fg = c.teal })
hi("@keyword.exception", { fg = c.teal })
hi("@keyword.modifier", { fg = c.teal })
hi("@keyword.coroutine", { fg = c.teal })
hi("@keyword.debug", { fg = c.teal })

-- Conditional / Repeat / Label / Operator / Exception (legacy captures still used)
hi("@conditional", { fg = c.teal })
hi("@repeat", { fg = c.teal })
hi("@label", { fg = c.teal }) -- label → teal
hi("@operator", { fg = c.teal }) -- operator → teal
hi("@exception", { fg = c.teal })

-- Types
hi("@type", { fg = c.blue }) -- type → blue
hi("@type.builtin", { fg = c.blue })
hi("@type.definition", { fg = c.blue })
hi("@type.qualifier", { fg = c.teal })

-- Namespaces / modules
hi("@module", { fg = c.blue }) -- no direct Zed mapping; blue matches constructor/type
hi("@module.builtin", { fg = c.blue })
hi("@namespace", { fg = c.blue }) -- legacy alias

-- Constants
hi("@constant", { fg = c.teal }) -- constant → teal
hi("@constant.builtin", { fg = c.teal })
hi("@constant.macro", { fg = c.teal })

-- Preprocessor
hi("@preproc", { fg = c.teal }) -- preproc → teal
hi("@include", { fg = c.teal })
hi("@define", { fg = c.teal })

-- Properties / Fields
hi("@property", { fg = c.fg, italic = true }) -- property → fg italic
hi("@field", { fg = c.fg, italic = true }) -- legacy alias

-- Parameters (legacy alias)
hi("@parameter", { fg = c.param_cyan, italic = true })

-- Attributes
hi("@attribute", { fg = c.fg, italic = true }) -- attribute → fg italic
hi("@attribute.builtin", { fg = c.fg, italic = true })

-- Punctuation
hi("@punctuation", { fg = c.slate }) -- punctuation → slate
hi("@punctuation.bracket", { fg = c.slate }) -- punctuation.bracket → slate
hi("@punctuation.delimiter", { fg = c.slate }) -- punctuation.delimiter → slate
hi("@punctuation.special", { fg = c.teal }) -- punctuation.special → teal
hi("@punctuation.list_marker", { fg = c.teal }) -- punctuation.list_marker → teal

-- Tags (HTML/JSX/XML)
hi("@tag", { fg = c.blue }) -- tag → blue
hi("@tag.builtin", { fg = c.blue })
hi("@tag.attribute", { fg = c.fg, italic = true })
hi("@tag.delimiter", { fg = c.slate })

-- Text / Markup (Markdown, RST, etc.)
hi("@text", { fg = c.fg })
hi("@text.strong", { bold = true })
hi("@text.emphasis", { italic = true })
hi("@text.underline", { underline = true })
hi("@text.strike", { strikethrough = true })
hi("@text.title", { fg = c.salmon }) -- title → salmon
hi("@text.uri", { fg = c.lavender, underline = true }) -- link_uri → lavender
hi("@text.literal", { fg = c.lavender }) -- text.literal → lavender
hi("@text.reference", { fg = c.rose, italic = true }) -- link_text → rose italic
hi("@text.todo", { fg = c.bg, bg = c.gold, bold = true })
hi("@text.note", { fg = c.teal })
hi("@text.warning", { fg = c.gold })
hi("@text.danger", { fg = c.salmon })
hi("@text.diff.add", { fg = c.sage })
hi("@text.diff.delete", { fg = c.salmon })

-- New-style markup captures (nvim 0.10+)
hi("@markup.heading", { fg = c.salmon, bold = true })
hi("@markup.heading.1", { fg = c.salmon, bold = true })
hi("@markup.heading.2", { fg = c.salmon, bold = true })
hi("@markup.heading.3", { fg = c.salmon, bold = true })
hi("@markup.heading.4", { fg = c.salmon, bold = true })
hi("@markup.heading.5", { fg = c.salmon, bold = true })
hi("@markup.heading.6", { fg = c.salmon, bold = true })
hi("@markup.bold", { bold = true })
hi("@markup.italic", { italic = true })
hi("@markup.strikethrough", { strikethrough = true })
hi("@markup.underline", { underline = true })
hi("@markup.raw", { fg = c.lavender }) -- text.literal → lavender
hi("@markup.raw.block", { fg = c.lavender })
hi("@markup.link", { fg = c.lavender, underline = true })
hi("@markup.link.label", { fg = c.rose, italic = true })
hi("@markup.link.url", { fg = c.lavender, underline = true })
hi("@markup.list", { fg = c.teal })
hi("@markup.list.checked", { fg = c.sage })
hi("@markup.list.unchecked", { fg = c.fg_muted })
hi("@markup.quote", { fg = c.fg_muted, italic = true })

-- Rust-specific
hi("@enum", { fg = c.blue }) -- enum → blue
hi("@lifetime", { fg = c.blue }) -- lifetime → blue
hi("@variant", { fg = c.blue }) -- variant → blue

-- Misc
hi("@embedded", { fg = c.fg }) -- embedded → fg
hi("@none", {})
hi("@conceal", { fg = c.fg_dim })

-- Hint inline
hi("@hint", { fg = c.blue, bg = c.bg_active }) -- hint → blue on ansi_black

-- ─── LSP Semantic Tokens ──────────────────────────────────────────────────────
-- These override Treesitter when an LSP provides semantic tokens.
hi("@lsp.type.class", { fg = c.blue })
hi("@lsp.type.comment", { fg = c.comment, italic = true })
hi("@lsp.type.decorator", { fg = c.fg, italic = true })
hi("@lsp.type.enum", { fg = c.blue })
hi("@lsp.type.enumMember", { fg = c.blue })
hi("@lsp.type.event", { fg = c.rose })
hi("@lsp.type.function", { fg = c.rose, italic = true })
hi("@lsp.type.interface", { fg = c.blue })
hi("@lsp.type.keyword", { fg = c.teal })
hi("@lsp.type.macro", { fg = c.rose, italic = true })
hi("@lsp.type.method", { fg = c.rose, italic = true })
hi("@lsp.type.modifier", { fg = c.teal })
hi("@lsp.type.namespace", { fg = c.blue })
hi("@lsp.type.number", { fg = c.rose })
hi("@lsp.type.operator", { fg = c.teal })
hi("@lsp.type.parameter", { fg = c.param_cyan, italic = true })
hi("@lsp.type.property", { fg = c.fg, italic = true })
hi("@lsp.type.regexp", { fg = c.lavender })
hi("@lsp.type.string", { fg = c.lavender })
hi("@lsp.type.struct", { fg = c.blue })
hi("@lsp.type.type", { fg = c.blue })
hi("@lsp.type.typeParameter", { fg = c.blue })
hi("@lsp.type.variable", { fg = c.fg, italic = true })

hi("@lsp.mod.deprecated", { strikethrough = true })
hi("@lsp.mod.readonly", { fg = c.teal })
hi("@lsp.mod.static", { fg = c.teal })

-- ─── LSP Diagnostics ──────────────────────────────────────────────────────────
hi("DiagnosticError", { fg = c.salmon })
hi("DiagnosticWarn", { fg = c.gold })
hi("DiagnosticInfo", { fg = c.teal })
hi("DiagnosticHint", { fg = c.hint_fg })
hi("DiagnosticOk", { fg = c.sage })
hi("DiagnosticUnderlineError", { sp = c.salmon, undercurl = true })
hi("DiagnosticUnderlineWarn", { sp = c.gold, undercurl = true })
hi("DiagnosticUnderlineInfo", { sp = c.teal, undercurl = true })
hi("DiagnosticUnderlineHint", { sp = c.hint_fg, undercurl = true })
hi("DiagnosticVirtualTextError", { fg = c.salmon })
hi("DiagnosticVirtualTextWarn", { fg = c.gold })
hi("DiagnosticVirtualTextInfo", { fg = c.teal })
hi("DiagnosticVirtualTextHint", { fg = c.hint_fg })
hi("DiagnosticFloatingError", { fg = c.salmon })
hi("DiagnosticFloatingWarn", { fg = c.gold })
hi("DiagnosticFloatingInfo", { fg = c.teal })
hi("DiagnosticFloatingHint", { fg = c.hint_fg })
hi("DiagnosticSignError", { fg = c.salmon })
hi("DiagnosticSignWarn", { fg = c.gold })
hi("DiagnosticSignInfo", { fg = c.teal })
hi("DiagnosticSignHint", { fg = c.hint_fg })

-- ─── Git Signs ────────────────────────────────────────────────────────────────
hi("GitSignsAdd", { fg = c.sage })
hi("GitSignsChange", { fg = c.gold })
hi("GitSignsDelete", { fg = c.salmon })
hi("GitSignsTopdelete", { fg = c.salmon })
hi("GitSignsChangedelete", { fg = c.gold })

-- Diff
hi("DiffAdd", { fg = c.sage, bg = "#253130" }) -- #82ad9a @15%
hi("DiffChange", { fg = c.gold, bg = "#2d2c27" }) -- #c9a874 @15%
hi("DiffDelete", { fg = c.salmon, bg = "#2e2528" }) -- #d1918f @15%
hi("DiffText", { fg = c.blue, bg = "#262c38" }) -- #a0b6e8 @15%
hi("Added", { fg = c.sage })
hi("Changed", { fg = c.gold })
hi("Removed", { fg = c.salmon })

-- ─── nvim-cmp / blink.cmp ─────────────────────────────────────────────────────
hi("CmpItemAbbr", { fg = c.fg })
hi("CmpItemAbbrMatch", { fg = c.blue, bold = true })
hi("CmpItemAbbrMatchFuzzy", { fg = c.blue })
hi("CmpItemAbbrDeprecated", { fg = c.fg_muted, strikethrough = true })
hi("CmpItemMenu", { fg = c.fg_muted })
hi("CmpItemKindText", { fg = c.fg })
hi("CmpItemKindFunction", { fg = c.rose })
hi("CmpItemKindMethod", { fg = c.rose })
hi("CmpItemKindConstructor", { fg = c.blue })
hi("CmpItemKindField", { fg = c.fg })
hi("CmpItemKindVariable", { fg = c.fg })
hi("CmpItemKindClass", { fg = c.blue })
hi("CmpItemKindInterface", { fg = c.blue })
hi("CmpItemKindModule", { fg = c.blue })
hi("CmpItemKindProperty", { fg = c.fg })
hi("CmpItemKindUnit", { fg = c.teal })
hi("CmpItemKindValue", { fg = c.rose })
hi("CmpItemKindEnum", { fg = c.blue })
hi("CmpItemKindKeyword", { fg = c.teal })
hi("CmpItemKindSnippet", { fg = c.lavender })
hi("CmpItemKindColor", { fg = c.rose })
hi("CmpItemKindFile", { fg = c.fg })
hi("CmpItemKindReference", { fg = c.rose })
hi("CmpItemKindFolder", { fg = c.blue })
hi("CmpItemKindEnumMember", { fg = c.blue })
hi("CmpItemKindConstant", { fg = c.teal })
hi("CmpItemKindStruct", { fg = c.blue })
hi("CmpItemKindEvent", { fg = c.rose })
hi("CmpItemKindOperator", { fg = c.teal })
hi("CmpItemKindTypeParameter", { fg = c.blue })

-- ─── Telescope ────────────────────────────────────────────────────────────────
hi("TelescopeNormal", { fg = c.fg, bg = c.bg_surface })
hi("TelescopeBorder", { fg = "#3d3f50", bg = c.bg_surface })
hi("TelescopeTitle", { fg = c.fg, bold = true })
hi("TelescopePromptPrefix", { fg = c.rose })
hi("TelescopeMatching", { fg = c.blue, bold = true })
hi("TelescopeSelection", { bg = c.bg_hover })
hi("TelescopeSelectionCaret", { fg = c.rose })

-- ─── nvim-tree ────────────────────────────────────────────────────────────────
hi("NvimTreeNormal", { fg = c.fg, bg = c.bg })
hi("NvimTreeRootFolder", { fg = c.rose, bold = true })
hi("NvimTreeFolderIcon", { fg = c.blue })
hi("NvimTreeFolderName", { fg = c.blue })
hi("NvimTreeOpenedFolderName", { fg = c.blue, italic = true })
hi("NvimTreeGitDirty", { fg = c.gold })
hi("NvimTreeGitNew", { fg = c.sage })
hi("NvimTreeGitDeleted", { fg = c.salmon })
hi("NvimTreeGitIgnored", { fg = c.fg_dim })
hi("NvimTreeIndentMarker", { fg = c.slate })

-- ─── Indent-blankline ─────────────────────────────────────────────────────────
hi("IblIndent", { fg = "#282a38" }) -- editor.indent_guide
hi("IblScope", { fg = "#2e303f" }) -- editor.indent_guide_active
hi("IndentBlanklineChar", { fg = "#282a38" })
hi("IndentBlanklineContextChar", { fg = "#2e303f" })

-- ─── Which-key ────────────────────────────────────────────────────────────────
hi("WhichKey", { fg = c.rose })
hi("WhichKeyGroup", { fg = c.blue })
hi("WhichKeyDesc", { fg = c.fg })
hi("WhichKeySeparator", { fg = c.slate })
hi("WhichKeyFloat", { bg = c.bg_surface })
hi("WhichKeyBorder", { fg = "#3d3f50", bg = c.bg_surface })

-- ─── Terminal Colors ──────────────────────────────────────────────────────────
vim.g.terminal_color_0 = c.bg_active -- ansi.black
vim.g.terminal_color_1 = c.salmon -- ansi.red
vim.g.terminal_color_2 = c.sage -- ansi.green
vim.g.terminal_color_3 = c.gold -- ansi.yellow
vim.g.terminal_color_4 = c.blue -- ansi.blue
vim.g.terminal_color_5 = c.lavender -- ansi.magenta
vim.g.terminal_color_6 = c.teal -- ansi.cyan
vim.g.terminal_color_7 = c.fg -- ansi.white
vim.g.terminal_color_8 = c.slate -- bright.black
vim.g.terminal_color_9 = c.salmon -- bright.red
vim.g.terminal_color_10 = c.sage -- bright.green
vim.g.terminal_color_11 = c.gold -- bright.yellow
vim.g.terminal_color_12 = c.blue -- bright.blue
vim.g.terminal_color_13 = c.lavender -- bright.magenta
vim.g.terminal_color_14 = c.teal -- bright.cyan
vim.g.terminal_color_15 = c.fg -- bright.white

-- Export palette for use in other configs (e.g. lualine, bufferline)
M.palette = c
return M
