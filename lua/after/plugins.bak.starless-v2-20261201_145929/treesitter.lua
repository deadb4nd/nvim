return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local parsers = {
				"bash",
				"c",
				"cpp",
				"go",
				"html",
				"lua",
				"luadoc",
				"markdown",
				"markdown_inline",
				"python",
				"rust",
				"javascript",
				"typescript",
				"tsx",
				"json",
				"css",
				"scss",
				"yaml",
				"toml",
				"vim",
				"vimdoc",
				"ocaml",
				"ocaml_interface",
				"sql",
				"gomod",
				"zsh",
				"cmake",
				"elixir",
				"java",
			}

			require("nvim-treesitter").install(parsers)

			-- nvim-treesitter main no longer enables highlighting for you.
			-- Start it per buffer; pcall keeps filetypes without a parser quiet.
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("starless-treesitter", { clear = true }),
				callback = function(args)
					if vim.bo[args.buf].buftype ~= "" then
						return
					end
					pcall(vim.treesitter.start, args.buf)
				end,
			})
		end,
	},
}
