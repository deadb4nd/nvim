return {

	-- gitsigns is defined in gitsigns.lua (full config with keymaps)

	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = {
			labels = "asdfghjklqwertyuiopzxcvbnm",
			-- `/` and `?` become flash multi-jump search: one keystroke lists
			-- every match on screen, a letter takes you to any of them, then
			-- `<C-s>` pops you back to the original position.
			search = { enabled = true },
			modes = { search = { enabled = true }, char = { enabled = false } },
			jump = {
				direction = "auto", -- `s` goes forward or back depending on cursor
				labels = true,
			},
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
			-- hearth themes Flash* highlights natively; no overrides needed
			require("flash").setup(opts)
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
		opts = {
			indent = { char = "│", tab_char = { "│" } },
			scope = {
				enabled = true,
				show_start = true,
				show_end = false,
				highlight = { "IblScope" }, -- faint emphasis on the current block (see colors.lua)
			},
			exclude = {
				filetypes = {
					"help", "lazy", "mason", "Trouble", "NvimTree",
					"netrw", "toggleterm", "dashboard", "neo-tree",
				},
			},
		},
	},

	{
		"windwp/nvim-ts-autotag",
		event = "InsertEnter",
		opts = {},
	},

	{ "stevearc/oil.nvim", cmd = { "Oil" } },

	{
		"3rd/image.nvim",
		build = false, -- skip the luarocks build step, see plugin README
		ft = { "markdown", "vimwiki" },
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
}
