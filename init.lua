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

-- that's it? will it work?
-- yes, it should work. the autocmd will run the callback function every time a buffer is read, which will start treesitter for that buffer.
