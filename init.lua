-- display-settings.lua ma opcje dodania tej krechy jebanej

vim.g.mapleader = " "
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
end
vim.opt.rtp:prepend(lazypath)
require("remaps.remaps")
require("lazy-settings")
require("display-settings")
require("after.plugins")

local mark = require("harpoon.mark")
local ui = require("harpoon.ui")

vim.keymap.set("n", "<leader>s", mark.add_file)
vim.keymap.set("n", "<C-e>", ui.toggle_quick_menu)

vim.keymap.set("n", "<C-j>", function()
	ui.nav_file(1)
end)
vim.keymap.set("n", "<C-k>", function()
	ui.nav_file(2)
end)
vim.keymap.set("n", "<C-l>", function()
	ui.nav_file(3)
end)
vim.keymap.set("n", "<C-n>", function()
	ui.nav_file(4)
end)
vim.cmd([[
  autocmd BufWritePre *.c,*.h Neoformat
]])

-- how do i run vim.treesitter.start() on buffer load? i want to start treesitter when i open a file, but it doesn't work when i put it in the after.plugins file, so i want to run it on buffer load
vim.api.nvim_create_autocmd("BufRead", {
	pattern = "*",
	callback = function()
		vim.treesitter.start()
	end,
})

--vim.cmd.colorscheme("neurotoxin")

vim.filetype.add({
	extension = {
		jinja = "htmldjango",
		jinja2 = "htmldjango",
		j2 = "htmldjango",
		html = "htmldjango", -- only if you want ALL .html treated as jinja
	},
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = "*.html",
	callback = function()
		local lines = vim.api.nvim_buf_get_lines(0, 0, 20, false)
		for _, line in ipairs(lines) do
			if line:match("{%%") or line:match("{{") then
				vim.bo.filetype = "htmldjango"
				return
			end
		end
	end,
})
vim.lsp.config("jinja_lsp", {
	filetypes = { "htmldjango", "jinja", "jinja2", "html" },
})
vim.lsp.enable("jinja_lsp")
