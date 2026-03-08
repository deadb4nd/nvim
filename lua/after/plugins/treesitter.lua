return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").setup({
				ensure_installed = {
					"bash",
					"c",
					"html",
					"lua",
					"luadoc",
					"markdown",
					"vim",
					"vimdoc",
					"go",
					"python",
					"rust",
					"javascript",
					"typescript",
					"json",
				},
			})
		end,
	},
}
