-- lualine: clean IDE-ish global statusline, matched to hearth.
return {
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = function()
			-- hearth — warm candlelit, gold main accent (alacritty/tmux/zsh share it)
			local c = {
				black1  = "#14100a", -- canvas (mode pill text)
				black2  = "#1e1811", -- raised bar
				black3  = "#14100a", -- section bars
				black5  = "#342a1a", -- hover/selection-ish
				black6  = "#6e5e40", -- inactive
				ash     = "#8f7e5c", -- muted
				gray    = "#f5ead2", -- text
				gold    = "#ffaf4d", -- amber/gold — normal mode pill (MAIN)
				moss    = "#a9cb58", -- green — insert
				sun     = "#f7d24b", -- yellow — command
				ember   = "#ef8a3c", -- copper — visual
				fire    = "#f04a4e", -- red — replace
				lagoon  = "#4bc5af", -- teal — terminal
				slate   = "#74b5e3",
				red     = "#f04a4e",
			}

			local theme = {
				normal = { a = { fg = c.black1, bg = c.gold },      b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				insert = { a = { fg = c.black1, bg = c.moss },     b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				visual = { a = { fg = c.black1, bg = c.ember },    b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				replace = { a = { fg = c.black1, bg = c.fire },    b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				command = { a = { fg = c.black1, bg = c.sun },     b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
				terminal = { a = { fg = c.black1, bg = c.lagoon }, b = { fg = c.gray, bg = c.black3 }, c = { fg = c.ash, bg = c.black2 } },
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
									return "♥ TERM"
								end
								return "♥ " .. (mode_map[vim.fn.mode()] or vim.fn.mode():upper())
							end,
							padding = { left = 1, right = 1 },
						},
					},
					lualine_b = {
						{ "branch", icon = "", color = { fg = c.gold } },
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