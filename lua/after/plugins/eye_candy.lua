return {

	-- gitsigns is defined in gitsigns.lua (full config with keymaps)

	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = {
			labels = "asdfghjklqwertyuiopzxcvbnm",
			search = { enabled = false },
			modes = { search = { enabled = false }, char = { enabled = false } },
			highlight = {
				backdrop = true,
				matches = true,
				priority = 5000,
				groups = {
					match = "FlashMatch",
					current = "FlashCurrent",
					backdrop = "FlashBackdrop",
					label = "FlashLabel",
				},
			},
		},
		config = function(_, opts)
			require("flash").setup(opts)
			-- Tokyonight Night palette
			local function set_hl()
				vim.api.nvim_set_hl(0, "FlashBackdrop", { fg = "#565f89" })
				vim.api.nvim_set_hl(0, "FlashMatch", { fg = "#ff9e64", bold = true })
				vim.api.nvim_set_hl(0, "FlashCurrent", { fg = "#1a1b26", bg = "#7dcfff", bold = true })
				vim.api.nvim_set_hl(0, "FlashLabel", { fg = "#1a1b26", bg = "#bb9af7", bold = true })
				vim.api.nvim_set_hl(0, "FlashPrompt", { fg = "#1a1b26", bg = "#bb9af7", bold = true })
				vim.api.nvim_set_hl(0, "FlashPromptIcon", { fg = "#bb9af7" })
				vim.api.nvim_set_hl(0, "FlashCursor", { fg = "#1a1b26", bg = "#bb9af7" })
			end
			set_hl()
			vim.api.nvim_create_autocmd("ColorScheme", { pattern = "*", callback = set_hl })
		end,
		keys = {
			{
				"s",
				mode = { "n", "x", "o" },
				function()
					require("flash").jump()
				end,
				desc = "Flash",
			},
			{
				"S",
				mode = { "n", "x", "o" },
				function()
					require("flash").treesitter()
				end,
				desc = "Flash Treesitter",
			},
			{
				"r",
				mode = "o",
				function()
					require("flash").remote()
				end,
				desc = "Remote Flash",
			},
			{
				"R",
				mode = { "o", "x" },
				function()
					require("flash").treesitter_search()
				end,
				desc = "Treesitter Search",
			},
			{
				"<c-s>",
				mode = { "c" },
				function()
					require("flash").toggle()
				end,
				desc = "Toggle Flash Search",
			},
		},
	},

	{
		"lukas-reineke/indent-blankline.nvim",
		event = "BufReadPost",
		main = "ibl",
	},

	{
		"windwp/nvim-ts-autotag",
		event = "InsertEnter",
		opts = {},
	},

	{ "stevearc/oil.nvim" },

	{
		"3rd/image.nvim",
		build = false, -- skip the luarocks build step, see plugin README
		opts = {
			backend = "kitty",
			processor = "magick_cli",
			integrations = {
				markdown = {
					enabled = true,
					only_render_image_at_cursor = false,
					floating_windows = false,
					filetypes = { "markdown", "vimwiki" },
				},
			},
			max_width_window_percentage = 80,
			max_height_window_percentage = 60,
		},
	},

	-- ---------- Full file previewer (images, fonts, certs, sqlite) ----------
	-- Goes further than image.nvim: previews fonts, zip/tar contents,
	-- x509 certs, sqlite schemas — all inline via the same protocol.
	{
		"adriancmiranda/glimpse.nvim",
		ft = { "oil", "neo-tree" },
		opts = {
			strategy = "auto", -- auto-detects Ghostty's kitty-protocol support
			pane_position = "right",
			pane_size = 40,
		},
	},

	{
		"folke/trouble.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {},
	},

	{
		"nvim-lualine/lualine.nvim",
	}
}
