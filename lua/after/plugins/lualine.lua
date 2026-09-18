-- lualine: clean IDE-ish global statusline, matched to vesper.
return {
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = function()
			-- vesper + apple: warm grey + cool steel-blue accent
			local c = {
				black1  = "#15140f", -- bg0 (mode pill text)
				black2  = "#191815", -- bg (editor canvas)
				black3  = "#242320", -- bg3 (section bars)
				black5  = "#2b2824", -- bg4 (selection-ish)
				black6  = "#5c554c", -- fg4 (inactive)
				ash     = "#5c554c", -- fg4 (comment)
				gray    = "#c2b9ac", -- fg1 (main text)
				blue    = "#8899ab", -- steel-blue — normal mode pill
				green   = "#94a482", -- moss — insert
				yellow  = "#9a9185", -- fg2 — command
				orange  = "#b88878", -- coral — visual
				pink    = "#b88878", -- coral — replace
				teal    = "#8899ab", -- steel-blue — terminal
				red     = "#b88878",
			}

			local theme = {
				normal = { a = { fg = c.black1, bg = c.blue },      b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				insert = { a = { fg = c.black1, bg = c.green },    b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				visual = { a = { fg = c.black1, bg = c.orange },   b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				replace = { a = { fg = c.black1, bg = c.red },     b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				command = { a = { fg = c.black1, bg = c.yellow },  b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				terminal = { a = { fg = c.black1, bg = c.teal },   b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				inactive = {
					a = { fg = c.black6, bg = c.black2, gui = "bold" },
					b = { fg = c.black6, bg = c.black2 },
					c = { fg = c.black6, bg = c.black2 },
				},
			}

			local mode_map = {
				n = "NORMAL", i = "INSERT", v = "VISUAL", V = "V·LINE",
				["\22"] = "V·BLOCK", c = "COMMAND", t = "TERM", R = "REPLACE",
				r = "PROMPT", ["!"] = "SHELL",
			}

			return {
				options = {
					theme = theme,
					globalstatus = true,
					component_separators = { left = "", right = "" },
					section_separators = { left = "", right = "" },
					disabled_filetypes = {
						statusline = { "NvimTree", "netrw", "toggleterm", "Trouble", "lazy", "mason", "help" },
						winbar = {},
					},
					always_show_tabline = false,
				},
				sections = {
					lualine_a = {
						{
							function()
								if vim.bo.filetype == "toggleterm" then
									return "TERM"
								end
								return mode_map[vim.fn.mode()] or vim.fn.mode():upper()
							end,
							padding = { left = 1, right = 1 },
						},
					},
					lualine_b = {
						{ "branch", icon = "", color = { fg = c.green } },
						{ "diff", symbols = { added = "+", modified = "~", removed = "-" }, color = { fg = c.ash }, padding = { left = 1 } },
						{
							"diagnostics",
							sources = { "nvim_lsp", "nvim_diagnostic" },
							sections = { "error", "warn", "info", "hint" },
							symbols = { error = "", warn = "", info = "", hint = "" },
							update_in_insert = false,
							always_visible = false,
							color = { fg = c.ash },
							padding = { left = 1 },
						},
					},
					lualine_c = {
						{ "filename", path = 0, shorting_target = 40, symbols = { modified = " ●" }, color = { fg = c.gray } },
					},
					lualine_x = {
						{ "lsp_progress", color = { fg = c.ash }, separator = "  " },
						{ "filetype", colored = true, icon_only = true, separator = " " },
					},
					lualine_y = {
						{ "location", padding = { left = 1 }, color = { fg = c.gray, gui = "bold" } },
					},
					lualine_z = {},
				},
				inactive_sections = {
					lualine_a = { "filename" },
					lualine_b = {},
					lualine_c = {},
					lualine_x = {},
					lualine_y = {},
					lualine_z = {},
				},
				winbar = {},
				inactive_winbar = {},
				extensions = {},
			}
		end,
	},
}