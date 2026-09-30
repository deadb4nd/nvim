return {
	-- ══════════════════════════════════════════════════════════════════════
	--  TOGGLETERM — floating terminal for npm/vite/electron dev servers
	-- ══════════════════════════════════════════════════════════════════════
	{
		"akinsho/toggleterm.nvim",
		event = "VeryLazy",
		config = function()
			require("toggleterm").setup({
				direction = "float",
				float_opts = { border = "curved" },
				open_mapping = [[<leader>tt]],
				start_in_insert = true,
				shade_terminals = true,
				close_on_exit = true,
			})

			-- Run the package.json `dev` script (vite / electron-vite)
			local Terminal = require("toggleterm.terminal").Terminal
			local dev_term
			local function run_dev()
				local cwd = vim.fn.getcwd()
				if vim.fn.filereadable(cwd .. "/package.json") == 0 then
					vim.notify("No package.json in " .. cwd, vim.log.levels.WARN)
					return
				end
				if not dev_term then
					dev_term = Terminal:new({
						cmd = "npm run dev",
						direction = "float",
						close_on_exit = false, -- keep the dev server alive between toggles
					})
				end
				dev_term:toggle()
			end

			-- Scoped to JS/TS/web feature types so it only appears in your webapp buffers
			vim.api.nvim_create_autocmd("FileType", {
				pattern = {
					"javascript", "typescript", "javascriptreact", "typescriptreact",
					"css", "scss", "html", "json", "jsonc", "markdown",
				},
				callback = function()
					vim.keymap.set("n", "<leader>rd", run_dev, { buffer = true, desc = "npm run dev" })
				end,
			})
		end,
	},

	-- ══════════════════════════════════════════════════════════════════════
	--  NVIM-TS-AUTOTAG — auto-close JSX/HTML/TSX tags
	-- ══════════════════════════════════════════════════════════════════════
	{
		"windwp/nvim-ts-autotag",
		event = "InsertEnter",
		opts = {},
	},
}