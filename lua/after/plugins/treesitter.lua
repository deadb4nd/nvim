return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").setup({
				ensure_installed = {
					"bash",
					"c",
					"cpp",
					"go",
					"html",
					"lua",
					"luadoc",
					"markdown",
					"python",
					"rust",
					"javascript",
					"typescript",
					"tsx",
					"json",
					"jsonc",
					"css",
					"scss",
					"yaml",
					"toml",
					"vim",
					"vimdoc",
					"ocaml",
					"ocaml_interface",
					"dune",
					"reason",
					"sql",
					"gomod",
				},
			})
		end,
	},
}
