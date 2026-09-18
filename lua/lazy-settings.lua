local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git", "clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	spec = {
		{ import = "after.plugins" },
	},
	change_detection = {
		enable = false,
		notify = false,
	},
	checker = { enabled = false },
	concurrency = 2,
	-- ── UI ────────────────────────────────────────────────────────────────
	ui = {
		border      = "rounded",
		title       = "Plugins",
		title_pos   = "center",
		size        = { width = 0.85, height = 0.85 },
		pills       = true,
		icons       = {
			cmd        = "  ",
			config     = "  ",
			event      = "  ",
			ft         = "  ",
			init       = "  ",
			import     = "  ",
			keys       = "  ",
			lazy       = "  ",
			loaded     = "  ",
			not_loaded = "  ",
			plugin     = "  ",
			runtime    = "  ",
			require    = "  ",
			source     = "  ",
			start      = "  ",
			task       = "  ",
			list       = { "●", "➜", "★", "‒" },
		},
		custom_keys = {},
	},
	-- ── Performance ───────────────────────────────────────────────────────
	performance = {
		cache = { enabled = true },
		reset_packpath = true,
		rtp = {
			disabled_plugins = {
				"2html_plugin", "bugreport", "compiler", "ftplugin",
				"getscript", "getscriptPlugin", "gzip", "logipat",
				"matchit", "matchparen", "optwin", "rplugin", "rrhelper",
				"spellfile_plugin", "synmenu", "syntax", "tar", "tarPlugin",
				"tohtml", "tutor", "vimball", "vimballPlugin", "zip", "zipPlugin",
				-- "netrwPlugin", "netrwSettings", "netrwFileHandlers",
			},
		},
	},
})
