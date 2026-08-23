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

-- Auto-regenerate compile_commands.json for PlatformIO projects
local function newest_mtime_in_dir(dir)
	if vim.fn.isdirectory(dir) == 0 then
		return -1
	end
	local newest = -1
	local handle = vim.uv.fs_scandir(dir)
	if not handle then
		return -1
	end
	while true do
		local name, typ = vim.uv.fs_scandir_next(handle)
		if not name then
			break
		end
		local path = dir .. "/" .. name
		if typ == "directory" then
			local sub_newest = newest_mtime_in_dir(path)
			if sub_newest > newest then
				newest = sub_newest
			end
		else
			local mtime = vim.fn.getftime(path)
			if mtime > newest then
				newest = mtime
			end
		end
	end
	return newest
end

local function pio_autobuild()
	local cwd = vim.fn.getcwd()
	local pio_ini = cwd .. "/platformio.ini"
	local compdb = cwd .. "/compile_commands.json"

	if vim.fn.filereadable(pio_ini) == 0 then
		return -- not a PlatformIO project, skip
	end

	local compdb_mtime = vim.fn.getftime(compdb) -- -1 if missing
	local pio_mtime = vim.fn.getftime(pio_ini)

	-- newest mtime across platformio.ini + src/, lib/, include/
	local newest = pio_mtime
	for _, sub in ipairs({ "src", "lib", "include" }) do
		local m = newest_mtime_in_dir(cwd .. "/" .. sub)
		if m > newest then
			newest = m
		end
	end

	if compdb_mtime ~= -1 and compdb_mtime >= newest then
		return -- already up to date, nothing changed since last compiledb
	end

	-- Extract first env name from platformio.ini: [env:xxx]
	local env = nil
	for line in io.lines(pio_ini) do
		local match = line:match("^%[env:([%w_%-]+)%]")
		if match then
			env = match
			break
		end
	end

	if not env then
		vim.notify("pio_autobuild: no [env:...] found in platformio.ini", vim.log.levels.WARN)
		return
	end

	vim.notify("PlatformIO: regenerating compile_commands.json (" .. env .. ")...", vim.log.levels.INFO)

	vim.fn.jobstart(
		{ "pio", "run", "-e", env, "-t", "compiledb" },
		{
			cwd = cwd,
			on_exit = function(_, code)
				if code == 0 then
					vim.notify("PlatformIO: compile_commands.json ready ✔", vim.log.levels.INFO)
					vim.schedule(function()
						local clients = vim.lsp.get_clients({ name = "clangd" })
						local ids = {}
						for _, client in ipairs(clients) do
							table.insert(ids, client.id)
						end
						vim.lsp.stop_client(ids)
						vim.defer_fn(function()
							vim.cmd("edit")
						end, 500)
					end)
				else
					vim.notify("PlatformIO: compiledb generation failed (exit " .. code .. ")",
						vim.log.levels.ERROR)
				end
			end,
		}
	)
end

vim.api.nvim_create_autocmd({ "VimEnter", "DirChanged" }, {
	callback = pio_autobuild,
})

-- Manual force-trigger: <leader>pc
vim.keymap.set("n", "<leader>pc", function()
	local cwd = vim.fn.getcwd()
	local pio_ini = cwd .. "/platformio.ini"

	if vim.fn.filereadable(pio_ini) == 0 then
		vim.notify("Not a PlatformIO project (no platformio.ini)", vim.log.levels.WARN)
		return
	end

	local env = nil
	for line in io.lines(pio_ini) do
		local match = line:match("^%[env:([%w_%-]+)%]")
		if match then
			env = match
			break
		end
	end

	if not env then
		vim.notify("pio_autobuild: no [env:...] found in platformio.ini", vim.log.levels.WARN)
		return
	end

	vim.notify("PlatformIO: force-regenerating compile_commands.json (" .. env .. ")...", vim.log.levels.INFO)

	vim.fn.jobstart(
		{ "pio", "run", "-e", env, "-t", "compiledb" },
		{
			cwd = cwd,
			on_exit = function(_, code)
				if code == 0 then
					vim.notify("PlatformIO: compile_commands.json ready ✔", vim.log.levels.INFO)
					vim.schedule(function()
						local clients = vim.lsp.get_clients({ name = "clangd" })
						local ids = {}
						for _, client in ipairs(clients) do
							table.insert(ids, client.id)
						end
						vim.lsp.stop_client(ids)
						vim.defer_fn(function()
							vim.cmd("edit")
						end, 500)
					end)
				else
					vim.notify("PlatformIO: compiledb generation failed (exit " .. code .. ")",
						vim.log.levels.ERROR)
				end
			end,
		}
	)
end, { desc = "PlatformIO: force compiledb regen" })
