vim.opt.termguicolors = true
vim.opt.ttyfast = true
vim.g.have_nerd_font = true
vim.opt.guicursor = "n-v-c:block"
vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true                                 -- persist undo history across sessions
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.fn.mkdir(vim.fn.stdpath("data") .. "/undodir", "p") -- ensure dir exists
vim.opt.hlsearch = false
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes:2"
vim.opt.updatetime = 10
vim.opt.colorcolumn = "80"
vim.opt.shortmess:append("sI")
vim.opt.pumblend       = 0
vim.opt.winblend       = 0

-- ── Layout & splits ───────────────────────────────────────────────────
vim.opt.splitright     = true -- vertical splits open to the right
vim.opt.splitbelow     = true -- horizontal splits open below
vim.opt.laststatus     = 3    -- single global statusline (required for lualine globalstatus)
vim.opt.cursorline     = true -- highlight the current line
vim.opt.mouse          = "a"  -- mouse support

-- ── Folds (treesitter-driven) ─────────────────────────────────────────
vim.opt.foldmethod     = "expr"
vim.opt.foldexpr       = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel      = 99 -- start with everything unfolded
vim.opt.foldlevelstart = 99
vim.opt.foldenable     = true
vim.opt.foldcolumn     = "1"
vim.opt.fillchars      = {
	eob       = " ",
	fold      = " ",
	foldopen  = "▾",
	foldclose = "▸",
	foldsep   = " ",
}

-- ── Diagnostic UI ─────────────────────────────────────────────────────
local diagnostic_signs = {
	{ name = "DiagnosticSignError", text = " " },
	{ name = "DiagnosticSignWarn", text = " " },
	{ name = "DiagnosticSignInfo", text = " " },
	{ name = "DiagnosticSignHint", text = "󰌵 " },
}
for _, sign in ipairs(diagnostic_signs) do
	vim.fn.sign_define(sign.name, { texthl = sign.name, text = sign.text, numhl = sign.name })
end

vim.diagnostic.config({
	severity_sort    = true,
	virtual_text     = { prefix = "●", source = "if_many", spacing = 2 },
	signs            = true,
	underline        = true,
	update_in_insert = false,
	float            = {
		focusable = true,
		style     = "minimal",
		border    = "rounded",
		source    = "always",
		header    = "",
		prefix    = "",
	},
})

-- ── Yank highlight ────────────────────────────────────────────────────
vim.api.nvim_create_autocmd("TextYankPost", {
	desc     = "Highlight when yanking (copying) text",
	group    = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function() vim.highlight.on_yank() end,
})

-- ── LSP float borders ─────────────────────────────────────────────────
vim.lsp.handlers["textDocument/hover"] = function(err, result, ctx, config)
	return vim.lsp.handlers.hover(err, result, ctx, vim.tbl_deep_extend("force", config or {}, { border = "rounded" }))
end

-- ── Netrw (fallback file browser) ────────────────────────────────────
vim.g.netrw_banner                     = 0 -- hide banner
vim.g.netrw_liststyle                  = 3 -- tree view
vim.g.netrw_browse_split               = 0
vim.g.netrw_winsize                    = 30
vim.g.netrw_altv                       = 1
vim.g.netrw_preview                    = 1

vim.api.nvim_create_autocmd("FileType", {
	pattern  = "netrw",
	callback = function()
		local function hl(name)
			return vim.api.nvim_get_hl(0, { name = name, link = false }) or {}
		end
		local normal = hl("Normal")
		vim.api.nvim_set_hl(0, "netrwDir", { fg = "#7aa2f7", bold = true }) -- tokyonight blue
		vim.api.nvim_set_hl(0, "netrwPlain", { fg = normal.fg })
		vim.api.nvim_set_hl(0, "netrwExe", { fg = "#9ece6a", bold = true }) -- tokyonight green
		vim.api.nvim_set_hl(0, "netrwSymLink", { fg = "#e0af68" })    -- tokyonight yellow
		vim.api.nvim_set_hl(0, "netrwTreeBar", { fg = "#292e42" })    -- tokyonight bg_highlight
		vim.api.nvim_set_option_value("winhighlight", "Normal:Normal", { win = 0 })
		vim.opt_local.laststatus = 0
		vim.opt_local.ruler = false
	end,
})
