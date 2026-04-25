return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("tokyonight").setup({
				style = "night",
				transparent = true,
				terminal_colors = true,
				styles = {
					comments = { italic = false },
					keywords = { italic = false },
					functions = {},
					variables = {},
					sidebars = "transparent",
					floats = "transparent",
				},
				on_highlights = function(hl, c)
					-- ── Pmenu (completion) ────────────────────────────────
					hl.Pmenu = { fg = c.fg_dark, bg = c.bg_dark }
					hl.PmenuSel = { fg = "NONE", bg = c.bg_highlight, bold = true }
					hl.PmenuSbar = { bg = c.bg_dark }
					hl.PmenuThumb = { bg = c.bg_highlight }

					-- ── Telescope — borderless three-panel look ───────────
					hl.TelescopeTitle = { fg = c.bg_dark, bg = c.purple, bold = true }
					hl.TelescopePromptNormal = { fg = c.fg, bg = c.bg_highlight }
					hl.TelescopePromptBorder = { fg = c.bg_highlight, bg = c.bg_highlight }
					hl.TelescopePromptPrefix = { fg = c.purple, bg = c.bg_highlight, bold = true }
					hl.TelescopePromptTitle = { fg = c.bg_dark, bg = c.purple, bold = true }
					hl.TelescopeResultsNormal = { fg = c.fg_dark, bg = c.bg_dark }
					hl.TelescopeResultsBorder = { fg = c.bg_dark, bg = c.bg_dark }
					hl.TelescopeResultsTitle = { fg = c.bg_dark, bg = c.red, bold = true }
					hl.TelescopePreviewNormal = { bg = "NONE" }
					hl.TelescopePreviewBorder = { fg = c.bg_dark, bg = "NONE" }
					hl.TelescopePreviewTitle = { fg = c.bg_dark, bg = c.green, bold = true }
					hl.TelescopeSelection = { fg = c.fg, bg = c.bg_highlight, bold = true }
					hl.TelescopeSelectionCaret = { fg = c.purple, bg = c.bg_highlight, bold = true }
					hl.TelescopeMatching = { fg = c.magenta, bold = true }

					-- ── Float borders ────────────────────────────────────
					hl.FloatBorder = { fg = c.purple, bg = "NONE" }
					hl.NormalFloat = { fg = c.fg, bg = "NONE" }

					-- ── Cmp highlights ───────────────────────────────────
					hl.CmpItemAbbrMatch = { fg = c.purple, bold = true }
					hl.CmpItemAbbrMatchFuzzy = { fg = c.cyan, bold = true }
					hl.CmpItemMenu = { fg = c.comment, italic = true }
					hl.CmpItemKindFunction = { fg = c.purple }
					hl.CmpItemKindMethod = { fg = c.purple }
					hl.CmpItemKindVariable = { fg = c.cyan }
					hl.CmpItemKindKeyword = { fg = c.green1 }
					hl.CmpItemKindSnippet = { fg = c.green1 }
					hl.CmpItemKindText = { fg = c.fg_dark }
					hl.CmpItemKindField = { fg = c.cyan }
					hl.CmpItemKindProperty = { fg = c.cyan }

					-- ── Cursorline ───────────────────────────────────────
					hl.CursorLine = { bg = c.bg_highlight }
					hl.CursorLineNr = { fg = c.purple, bold = true }

					-- ── Rainbow indent guides ────────────────────────────
					hl.RainbowRed = { fg = c.red }
					hl.RainbowYellow = { fg = c.yellow }
					hl.RainbowBlue = { fg = c.blue }
					hl.RainbowOrange = { fg = c.orange }
					hl.RainbowGreen = { fg = c.green }
					hl.RainbowViolet = { fg = c.purple }
					hl.RainbowCyan = { fg = c.cyan }

					-- ── Transparent background ────────────────────────────
					hl.Normal = { bg = "NONE" }
					hl.NormalNC = { bg = "NONE" }
					hl.SignColumn = { bg = "NONE" }
					hl.StatusLine = { bg = "NONE" }
					hl.StatusLineNC = { bg = "NONE" }
					hl.WinBar = { bg = "NONE" }
					hl.WinBarNC = { bg = "NONE" }
				end,
			})
			vim.cmd.colorscheme("tokyonight-night")
		end,
	},
}
