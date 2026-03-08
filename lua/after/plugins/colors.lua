function ColorMyPencils(color)
	color = color or "rose-pine-moon"
	vim.cmd.colorscheme(color)
end

return {

	-- {
	-- 	"rose-pine/neovim",
	-- 	name = "rose-pine",
	-- 	config = function()
	-- 		require("rose-pine").setup({
	-- 			disable_background = true,
	-- 			styles = {
	-- 				italic = false,
	-- 				bold = false,
	-- 			},
	-- 		})
	--
	-- 		ColorMyPencils()
	-- 	end,
	-- },
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
		config = function()
			require("tokyonight").setup({
				style = "night", -- "storm" | "moon" | "night" | "day"
				light_style = "day", -- style used when background is light
				transparent = true, -- enable transparent background
				terminal_colors = true, -- configure terminal colors
				styles = {
					comments = { italic = true },
					keywords = { italic = false },
					functions = {},
					variables = {},
					sidebars = "dark", -- "dark" | "transparent" | "normal"
					floats = "dark",
				},
				day_brightness = 0.3,
				dim_inactive = false, -- dim inactive windows
				lualine_bold = false,
			})

			ColorMyPencils("tokyonight-storm")
		end,
	},
}
