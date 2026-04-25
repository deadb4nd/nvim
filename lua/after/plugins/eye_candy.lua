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
		config = function()
			local hooks = require("ibl.hooks")
			-- Rainbow colors (rose-pine-moon)
			local rainbow = {
				"RainbowRed",
				"RainbowOrange",
				"RainbowYellow",
				"RainbowGreen",
				"RainbowBlue",
				"RainbowViolet",
				"RainbowCyan",
			}
			local function set_hl()
				vim.api.nvim_set_hl(0, "IblScope", { fg = "#bb9af7", bold = false }) -- tokyonight magenta scope
			end
			set_hl()
			vim.api.nvim_create_autocmd("ColorScheme", { pattern = "*", callback = set_hl })
			hooks.register(hooks.type.HIGHLIGHT_SETUP, set_hl)
			hooks.register(hooks.type.HIGHLIGHT_SETUP, function(_)
				vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#f7768e" })
				vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#ff9e64" })
				vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#e0af68" })
				vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#9ece6a" })
				vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#7aa2f7" })
				vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#bb9af7" })
				vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#7dcfff" })
			end)
			require("ibl").setup({
				indent = { char = "│", tab_char = "│", highlight = rainbow },
				scope = { enabled = true, char = "│", highlight = "IblScope", show_start = false, show_end = false },
				exclude = {
					filetypes = {
						"dashboard",
						"alpha",
						"starter",
						"neo-tree",
						"NvimTree",
						"Trouble",
						"lazy",
						"mason",
						"help",
						"toggleterm",
					},
				},
			})
		end,
	},

	{
		"windwp/nvim-ts-autotag",
		event = "InsertEnter",
		opts = {},
	},

	-- ── TODO / FIXME / NOTE highlights ───────────────────────────────────
	{
		"folke/todo-comments.nvim",
		event = "BufReadPost",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			signs = true,
			keywords = {
				FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
				TODO = { icon = " ", color = "info" },
				HACK = { icon = " ", color = "warning" },
				WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
				PERF = { icon = " ", color = "hint", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
				NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
			},
			highlight = { before = "", keyword = "wide", after = "fg" },
		},
		keys = {
			{
				"]t",
				function()
					require("todo-comments").jump_next()
				end,
				desc = "Next TODO",
			},
			{
				"[t",
				function()
					require("todo-comments").jump_prev()
				end,
				desc = "Prev TODO",
			},
			{ "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Find TODOs" },
		},
	},

	-- ── Word-under-cursor highlight ───────────────────────────────────────
	{
		"RRethy/vim-illuminate",
		event = "BufReadPost",
		config = function()
			require("illuminate").configure({
				providers = { "lsp", "treesitter", "regex" },
				delay = 80,
				under_cursor = true,
				large_file_cutoff = 3000,
				filetypes_denylist = { "NvimTree", "Trouble", "lazy", "mason", "toggleterm", "TelescopePrompt" },
			})
			local function set_hl()
				vim.api.nvim_set_hl(0, "IlluminatedWordText", { bg = "#292e42" })
				vim.api.nvim_set_hl(0, "IlluminatedWordRead", { bg = "#292e42" })
				vim.api.nvim_set_hl(0, "IlluminatedWordWrite", { bg = "#33395b" })
			end
			set_hl()
			vim.api.nvim_create_autocmd("ColorScheme", { pattern = "*", callback = set_hl })
		end,
	},

	-- ── Mode-aware line-number color ──────────────────────────────────────
	{
		"mawkler/modicator.nvim",
		event = "BufReadPost",
		opts = {
			show_warnings = false,
			highlights = { defaults = { bold = true } },
			integration = { lualine = { enabled = true, highlight = "a" } },
		},
	},

	-- ── Animated cursor smear ─────────────────────────────────────────────
	{
		"sphamba/smear-cursor.nvim",
		enabled = true,
		event = "BufReadPost",
		opts = {
			stiffness = 0.8,
			trailing_stiffness = 0.5,
			distance_stop_animating = 0.5,
			hide_target_hack = true,
			legacy_computing_symbols_support = false,
		},
	},

	-- ── Decorated scrollbar (git + diagnostics marks) ─────────────────────
	{
		"lewis6991/satellite.nvim",
		event = "BufReadPost",
		config = function()
			require("satellite").setup({
				current_only = false,
				winblend = 0,
				zindex = 40,
				handlers = {
					cursor = { enable = false },
					search = { enable = true },
					diagnostic = {
						enable = true,
						signs = { "─", "─", "─" },
						min_severity = vim.diagnostic.severity.WARN,
					},
					gitsigns = {
						enable = true,
						signs = { add = "│", change = "│", delete = "─" },
					},
					marks = { enable = false },
				},
			})
		end,
	},

	-- ── Start screen ──────────────────────────────────────────────────────
	{
		"goolord/alpha-nvim",
		event = "VimEnter",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")

			dashboard.section.header.val = {
				"",
				"                                                    ",
				"  ███╗   ██╗ ███████╗  ██████╗  ██╗   ██╗ ██╗ ███╗   ███╗ ",
				"  ████╗  ██║ ██╔════╝ ██╔═══██╗ ██║   ██║ ██║ ████╗ ████║ ",
				"  ██╔██╗ ██║ █████╗   ██║   ██║ ██║   ██║ ██║ ██╔████╔██║ ",
				"  ██║╚██╗██║ ██╔══╝   ██║   ██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║ ",
				"  ██║ ╚████║ ███████╗ ╚██████╔╝  ╚████╔╝  ██║ ██║ ╚═╝ ██║ ",
				"  ╚═╝  ╚═══╝ ╚══════╝  ╚═════╝    ╚═══╝   ╚═╝ ╚═╝     ╚═╝ ",
				"                                                    ",
				"             ⚡ t o k y o n i g h t ⚡              ",
				"",
			}
			dashboard.section.header.opts.hl = "AlphaHeader"

			dashboard.section.buttons.val = {
				dashboard.button("f", "  Find file", ":Telescope find_files<CR>"),
				dashboard.button("r", "󰄉  Recent files", ":Telescope oldfiles<CR>"),
				dashboard.button("g", "  Live grep", ":Telescope live_grep<CR>"),
				dashboard.button("b", "  Buffers", ":Telescope buffers<CR>"),
				dashboard.button("l", "  Lazy", ":Lazy<CR>"),
				dashboard.button("q", "  Quit", ":qa<CR>"),
			}
			dashboard.section.buttons.opts.hl = "AlphaButtons"
			dashboard.section.footer.opts.hl = "AlphaFooter"

			local function set_hl()
				vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#7aa2f7", bold = true })
				vim.api.nvim_set_hl(0, "AlphaButtons", { fg = "#c0caf5" })
				vim.api.nvim_set_hl(0, "AlphaShortcut", { fg = "#bb9af7", bold = true })
				vim.api.nvim_set_hl(0, "AlphaFooter", { fg = "#565f89", italic = true })
			end
			set_hl()
			vim.api.nvim_create_autocmd("ColorScheme", { pattern = "*", callback = set_hl })

			alpha.setup(dashboard.opts)

			-- hide statusline on the dashboard
			vim.api.nvim_create_autocmd("User", {
				pattern = "AlphaReady",
				callback = function()
					vim.o.laststatus = 0
					vim.o.showtabline = 0
				end,
			})
			vim.api.nvim_create_autocmd("BufUnload", {
				callback = function()
					vim.o.laststatus = 3
				end,
			})
		end,
	},

	{ "stevearc/oil.nvim" },

	-- ── Window separator line (cleaner splits) ────────────────────────────
	{
		"nvim-zh/colorful-winsep.nvim",
		event = "WinNew",
		config = function()
			require("colorful-winsep").setup({
				hi = { fg = "#7aa2f7" },
				symbols = { "─", "│", "╭", "╮", "╰", "╯" },
				no_exec_files = { "NvimTree", "neo-tree", "packer", "TelescopePrompt", "mason", "lazy" },
			})
		end,
	},

	{
		"AlexandrosAlexiou/kotlin.nvim",
		ft = { "kotlin" },
		dependencies = {
			"mason.nvim",
			"mason-lspconfig.nvim",
			"oil.nvim",
			"trouble.nvim",
		},
		config = function()
			require("kotlin").setup({
				root_markers = {
					"gradlew",
					".git",
					"mvnw",
					"settings.gradle",
				},
				jre_path = nil, -- Use bundled JRE (recommended)

				jdk_for_symbol_resolution = nil, -- Auto-detect from project

				jvm_args = {
					"-Xmx4g", -- Increase max heap (useful for large projects)
				},
				inlay_hints = {
					enabled = true, -- Enable inlay hints (auto-enable on LSP attach)
					parameters = true, -- Show parameter names
					parameters_compiled = true, -- Show compiled parameter names
					parameters_excluded = false, -- Show excluded parameter names
					types_property = true, -- Show property types
					types_variable = true, -- Show local variable types
					function_return = true, -- Show function return types
					function_parameter = true, -- Show function parameter types
					lambda_return = true, -- Show lambda return types
					lambda_receivers_parameters = true, -- Show lambda receivers/parameters
					value_ranges = true, -- Show value ranges
					kotlin_time = true, -- Show kotlin.time warnings
				},
			})
		end,
	},
}
