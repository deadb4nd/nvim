return {
	{
		"nvim-telescope/telescope.nvim",
		event = "VeryLazy",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
				cond = function()
					return vim.fn.executable("make") == 1
				end,
			},
			{ "nvim-telescope/telescope-ui-select.nvim" },
			{ "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font },
		},
		config = function()
			local telescope = require("telescope")
			local actions = require("telescope.actions")
			local actions_layout = require("telescope.actions.layout")

			-- ── Highlight setup ───────────────────────────────────────────
			-- Reads from the active colorscheme at runtime — no hardcoded hex.
			local function hl(group, attr, fallback)
				local ok, result = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
				if ok and result and result[attr] then
					return string.format("#%06x", result[attr])
				end
				return fallback or "NONE"
			end

			local function set_hl()
				local normal_bg = hl("Normal", "bg", "#1e1e2e")
				local normal_fg = hl("Normal", "fg", "#cdd6f4")
				local float_bg = hl("NormalFloat", "bg", normal_bg)
				local pmenu_bg = hl("Pmenu", "bg", float_bg)
				local comment_fg = hl("Comment", "fg", "#585b70")
				local visual_bg = hl("Visual", "bg", pmenu_bg)

				local blue = hl("Function", "fg", "#89b4fa")
				local cyan = hl("DiagnosticHint", "fg", "#89dceb")
				local orange = hl("DiagnosticWarn", "fg", "#fab387")
				local magenta = hl("Statement", "fg", "#cba6f7")
				local mag_bg = hl("Visual", "bg", pmenu_bg)
				local blue_d = hl("MatchParen", "bg", visual_bg)

				local groups = {
					-- Window chrome
					TelescopeNormal = { fg = comment_fg, bg = float_bg },
					TelescopeBorder = { fg = float_bg, bg = float_bg },

					-- Prompt zone (brightest, matches lualine mode pill feel)
					TelescopePromptNormal = { fg = normal_fg, bg = pmenu_bg },
					TelescopePromptBorder = { fg = pmenu_bg, bg = pmenu_bg },
					TelescopePromptPrefix = { fg = blue, bg = pmenu_bg, bold = true },
					TelescopePromptCounter = { fg = comment_fg, bg = pmenu_bg },
					TelescopePromptTitle = { fg = normal_bg, bg = blue, bold = true },

					-- Results zone
					TelescopeResultsNormal = { fg = comment_fg, bg = float_bg },
					TelescopeResultsBorder = { fg = float_bg, bg = float_bg },
					TelescopeResultsTitle = { fg = normal_bg, bg = blue_d, bold = true },

					-- Preview zone (deepest)
					TelescopePreviewNormal = { fg = comment_fg, bg = normal_bg },
					TelescopePreviewBorder = { fg = normal_bg, bg = normal_bg },
					TelescopePreviewTitle = { fg = normal_bg, bg = cyan, bold = true },

					-- Selection
					TelescopeSelection = { fg = normal_fg, bg = pmenu_bg, bold = true },
					TelescopeSelectionCaret = { fg = blue, bg = pmenu_bg, bold = true },

					-- Fuzzy matches
					TelescopeMatching = { fg = orange, bold = true },

					-- Preview accents
					TelescopePreviewLine = { bg = pmenu_bg },
					TelescopePreviewMatch = { fg = orange, bold = true },
					TelescopePreviewMessageFillchar = { fg = comment_fg },

					-- Multi-select
					TelescopeMultiIcon = { fg = magenta, bold = true },
					TelescopeMultiSelection = { fg = magenta, bg = mag_bg },
				}

				for group, opts in pairs(groups) do
					vim.api.nvim_set_hl(0, group, opts)
				end
			end

			set_hl()
			vim.api.nvim_create_autocmd("ColorScheme", { pattern = "*", callback = set_hl })

			-- ── Setup ─────────────────────────────────────────────────────
			telescope.setup({
				defaults = {
					prompt_prefix = "  ",
					selection_caret = "  ",
					entry_prefix = "   ",
					multi_icon = " 󰄬 ",

					border = true,
					borderchars = { " ", " ", " ", " ", " ", " ", " ", " " },

					results_title = "",
					prompt_title = "",
					preview_title = "",

					sorting_strategy = "ascending",
					layout_strategy = "horizontal",
					layout_config = {
						horizontal = {
							prompt_position = "top",
							preview_width = 0.58,
							mirror = false,
						},
						width = 0.92,
						height = 0.87,
						preview_cutoff = 1,
					},

					winblend = 0,
					color_devicons = true,
					set_env = { ["COLORTERM"] = "truecolor" },
					scroll_strategy = "cycle",
					selection_strategy = "reset",
					path_display = { "truncate" },

					file_sorter = require("telescope.sorters").get_fuzzy_file,
					generic_sorter = require("telescope.sorters").get_generic_fuzzy_sorter,

					vimgrep_arguments = {
						"rg",
						"--color=never",
						"--no-heading",
						"--with-filename",
						"--line-number",
						"--column",
						"--smart-case",
						"--hidden",
						"--glob=!.git/*",
						"--respect-gitignore",
					},

					file_ignore_patterns = {
						"%.git/",
						"node_modules/",
						"%.DS_Store",
						"__pycache__/",
						"%.tox/",
						"%.venv/",
						"venv/",
						"env/",
						"ENV/",
						"dist/",
						"build/",
						"target/",
						"vendor/",
						"%.lock",
						"%.tmp",
						"%.log",
						"%.sqlite",
						"%.db",
						"%.cache/",
						"%.idea/",
						"%.vscode/",
						"%.swp",
						"%.swo",
						"~$",
					},

					mappings = {
						i = {
							["<C-j>"] = actions.move_selection_next,
							["<C-k>"] = actions.move_selection_previous,
							["<C-n>"] = actions.cycle_history_next,
							["<C-p>"] = actions.cycle_history_prev,
							["<C-u>"] = actions.preview_scrolling_up,
							["<C-d>"] = actions.preview_scrolling_down,
							["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
							["<M-q>"] = actions.send_to_qflist + actions.open_qflist,
							["<M-p>"] = actions_layout.toggle_preview,
							["<C-_>"] = actions.which_key,
							["<Esc>"] = actions.close,
							["<CR>"] = actions.select_default,
							["<C-x>"] = actions.select_horizontal,
							["<C-v>"] = actions.select_vertical,
							["<C-t>"] = actions.select_tab,
						},
						n = {
							["<C-j>"] = actions.move_selection_next,
							["<C-k>"] = actions.move_selection_previous,
							["<C-u>"] = actions.preview_scrolling_up,
							["<C-d>"] = actions.preview_scrolling_down,
							["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
							["<M-q>"] = actions.send_to_qflist + actions.open_qflist,
							["q"] = actions.close,
							["<M-p>"] = actions_layout.toggle_preview,
							["?"] = actions.which_key,
							["<CR>"] = actions.select_default,
							["<C-x>"] = actions.select_horizontal,
							["<C-v>"] = actions.select_vertical,
							["<C-t>"] = actions.select_tab,
							["j"] = actions.move_selection_next,
							["k"] = actions.move_selection_previous,
							["H"] = actions.move_to_top,
							["M"] = actions.move_to_middle,
							["L"] = actions.move_to_bottom,
							["gg"] = actions.move_to_top,
							["G"] = actions.move_to_bottom,
						},
					},
				},

				pickers = {
					find_files = {
						previewer = true,
						hidden = true,
						find_command = vim.fn.executable("fd") == 1 and {
							"fd",
							"--type",
							"f",
							"--hidden",
							"--follow",
							"--exclude",
							".git",
							"--ignore-file",
							".gitignore",
						} or nil,
					},
					git_files = { show_untracked = true, previewer = true },
					buffers = {
						previewer = true,
						sort_lastused = true,
						sort_mru = true,
						mappings = {
							i = { ["<C-d>"] = actions.delete_buffer },
							n = { ["dd"] = actions.delete_buffer },
						},
					},
					oldfiles = { previewer = true },
					live_grep = { previewer = true, additional_args = { "--hidden", "--respect-gitignore" } },
					grep_string = { previewer = true, additional_args = { "--hidden", "--respect-gitignore" } },
					current_buffer_fuzzy_find = { previewer = true },
					lsp_references = { previewer = true, initial_mode = "normal" },
					lsp_definitions = { previewer = true, initial_mode = "normal" },
					lsp_document_symbols = { previewer = true },
					lsp_workspace_symbols = { previewer = true },
					diagnostics = { previewer = true, initial_mode = "normal" },
					help_tags = { previewer = true },
					man_pages = { previewer = true },
					commands = { previewer = true },
					colorscheme = { enable_preview = true },
				},

				extensions = {
					fzf = {
						fuzzy = true,
						override_generic_sorter = true,
						override_file_sorter = true,
						case_mode = "smart_case",
					},
					["ui-select"] = {
						require("telescope.themes").get_cursor({
							border = true,
							borderchars = { " ", " ", " ", " ", " ", " ", " ", " " },
							winblend = 0,
							previewer = false,
							layout_config = { width = 0.4, height = 0.4 },
						}),
					},
				},
			})

			pcall(telescope.load_extension, "fzf")
			pcall(telescope.load_extension, "ui-select")

			-- ── Keymaps ───────────────────────────────────────────────────
			local builtin = require("telescope.builtin")

			vim.keymap.set("n", "<leader>pf", function()
				vim.fn.system("git rev-parse --is-inside-work-tree")
				if vim.v.shell_error == 0 then
					builtin.git_files({ show_untracked = true })
				else
					builtin.find_files()
				end
			end, { desc = " Find Files / Git Files" })

			vim.keymap.set("n", "<leader>pF", builtin.find_files, { desc = " Find All Files" })
			vim.keymap.set("n", "<leader>/", function()
				builtin.current_buffer_fuzzy_find({ previewer = false })
			end, { desc = " Fuzzy Find (Buffer)" })
			vim.keymap.set("n", "<leader>l", function()
				builtin.live_grep({ grep_open_files = true, additional_args = { "--hidden", "--respect-gitignore" } })
			end, { desc = " Live Grep (Open Files)" })
			vim.keymap.set("n", "<leader>L", function()
				builtin.live_grep({ additional_args = { "--hidden", "--respect-gitignore" } })
			end, { desc = " Live Grep (Project)" })

			vim.keymap.set("n", "<leader>?", builtin.oldfiles, { desc = " History" })
			vim.keymap.set("n", "<leader>b", builtin.buffers, { desc = "󰓩 Buffers" })
			vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = " Help Tags" })
			vim.keymap.set("n", "<leader>fc", builtin.commands, { desc = " Commands" })
			vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = " Keymaps" })
			vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = " Diagnostics" })
			vim.keymap.set("n", "<leader>fr", builtin.resume, { desc = " Resume" })
			vim.keymap.set("n", "<leader>fs", builtin.lsp_document_symbols, { desc = " Document Symbols" })
			vim.keymap.set("n", "<leader>fS", builtin.lsp_workspace_symbols, { desc = " Workspace Symbols" })
			vim.keymap.set("n", "<leader>fw", builtin.grep_string, { desc = " Grep Word" })
			vim.keymap.set("n", "<leader>gc", builtin.git_commits, { desc = " Commits" })
			vim.keymap.set("n", "<leader>gb", builtin.git_branches, { desc = " Branches" })
			vim.keymap.set("n", "<leader>gs", builtin.git_status, { desc = " Status" })
		end,
	},
}
