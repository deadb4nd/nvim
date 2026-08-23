function ColorMyPencils(color)
	color = color
	vim.cmd.colorscheme(color)

	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

return {

	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
		config = function()
			vim.cmd.colorscheme("tokyonight-storm")
		end
	},


	-- {
	-- 	'kaiuri/nvim-juliana',
	-- 	lazy = false,
	-- 	opts = { --[=[ configuration --]=] },
	-- 	config = function()
	-- 		vim.cmd.colorscheme("juliana")
	-- 	end
	-- },



	-- {
	-- 	"navarasu/onedark.nvim",
	-- 	priority = 1000, -- make sure to load this before all the other start plugins
	-- 	config = function()
	-- 		require('onedark').setup {
	-- 			style = 'darker'
	-- 		}
	-- 		-- require('onedark').load()
	-- 		vim.cmd.colorscheme("oxdex")
	-- 	end
	-- },

	{
		"rebelot/kanagawa.nvim",
		config = function()
			-- Default options:
			require('kanagawa').setup({
				compile = false, -- enable compiling the colorscheme
				undercurl = true, -- enable undercurls
				commentStyle = { italic = true },
				functionStyle = {},
				keywordStyle = { italic = true },
				statementStyle = { bold = true },
				typeStyle = {},
				transparent = false, -- do not set background color
				dimInactive = false, -- dim inactive window `:h hl-NormalNC`
				terminalColors = true, -- define vim.g.terminal_color_{0,17}
				colors = { -- add/modify theme and palette colors
					palette = {},
					theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
				},
				-- In your kanagawa config
				overrides = function(colors)
					return {
						-- Mute the remaining cyan/teal to grey-blue
						["@operator"] = { fg = colors.palette.dragonBlue },
						["@function.builtin"] = { fg = colors.palette.dragonBlue },
						Special = { fg = colors.palette.dragonBlue },

						-- Remove italic from comments — italics create micro-saccadic jitter
						Comment = { fg = colors.palette.dragonAsh, italic = false },

						-- Flatten search to something that does not flashbang
						Search = { fg = colors.palette.dragonBlack0, bg = colors.palette.dragonBlue },
						IncSearch = { fg = colors.palette.dragonBlack0, bg = colors.palette.dragonYellow },

						-- Kill bold in visual mode
						Visual = { bg = colors.palette.dragonBg3 },
					}
				end,
				theme = "dragon", -- Load "wave" theme
				background = { -- map the value of 'background' option to a theme
					dark = "wave", -- try "dragon" !
					light = "lotus"
				},
			})

			-- setup must be called before loading
			vim.cmd("colorscheme kanagawa-dragon")
		end
	}
}
