return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = function()
			-- ╔══════════════════════════════════════════╗
			-- ║   Tokyo Night Storm — Stellar Edition    ║
			-- ╚══════════════════════════════════════════╝

			local s = {
				-- Base
				bg = "#24283b",
				bg_dark = "#1f2335",
				bg_mid = "#2a2f45",
				bg_float = "#1a1e2e",
				fg = "#c0caf5",
				fg_dim = "#a9b1d6",
				fg_ghost = "#565f89",
				-- Accent palette
				blue = "#7aa2f7",
				blue_bright = "#adc5ff",
				blue_deep = "#3d59a1",
				blue_muted = "#2d3f76",
				cyan = "#7dcfff",
				cyan_deep = "#0d3b52",
				teal = "#1abc9c",
				green = "#9ece6a",
				green_bright = "#b9f27c",
				green_dim = "#1e3a1e",
				magenta = "#bb9af7",
				magenta_dim = "#4e3d7a",
				purple = "#9d7cd8",
				purple_dim = "#3d2d6e",
				orange = "#ff9e64",
				orange_dim = "#6b3f1a",
				red = "#f7768e",
				red_dim = "#5a1f2e",
				yellow = "#e0af68",
				yellow_dim = "#5a4010",
			}

			-- Mode → bright color
			local function mode_color()
				local map = {
					n = s.blue,
					i = s.green,
					v = s.magenta,
					V = s.magenta,
					[""] = s.purple,
					c = s.orange,
					R = s.red,
					Rv = s.red,
					s = s.yellow,
					S = s.yellow,
					t = s.teal,
					["!"] = s.red,
					no = s.blue,
					ic = s.yellow,
					cv = s.red,
					ce = s.red,
					r = s.cyan,
					rm = s.cyan,
					["r?"] = s.cyan,
				}
				return map[vim.fn.mode()] or s.blue
			end

			-- Mode → dim/dark tinted bg
			local function mode_dim()
				local map = {
					n = s.blue_muted,
					i = s.green_dim,
					v = s.magenta_dim,
					V = s.magenta_dim,
					[""] = s.purple_dim,
					c = s.orange_dim,
					R = s.red_dim,
					Rv = s.red_dim,
					s = s.yellow_dim,
					S = s.yellow_dim,
					t = "#0d2e26",
					["!"] = s.red_dim,
					no = s.blue_muted,
					ic = s.yellow_dim,
					cv = s.red_dim,
					ce = s.red_dim,
					r = s.cyan_deep,
					rm = s.cyan_deep,
					["r?"] = s.cyan_deep,
				}
				return map[vim.fn.mode()] or s.blue_muted
			end

			local conditions = {
				buffer_not_empty = function()
					return vim.fn.empty(vim.fn.expand("%:t")) ~= 1
				end,
				wide = function()
					return vim.fn.winwidth(0) > 85
				end,
				med = function()
					return vim.fn.winwidth(0) > 65
				end,
			}

			local config = {
				options = {
					component_separators = "",
					section_separators = { left = "", right = "" },
					theme = {
						normal = { c = { fg = s.fg_dim, bg = s.bg } },
						inactive = { c = { fg = s.fg_ghost, bg = s.bg_dark } },
					},
					disabled_filetypes = {
						statusline = {
							"dashboard",
							"alpha",
							"starter",
							"neo-tree",
							"NvimTree",
							"Trouble",
							"lazy",
							"mason",
						},
					},
					globalstatus = true,
					always_divide_middle = true,
				},
				sections = {
					lualine_a = {},
					lualine_b = {},
					lualine_y = {},
					lualine_z = {},
					lualine_c = {},
					lualine_x = {},
				},
				inactive_sections = {
					lualine_a = {},
					lualine_b = {},
					lualine_y = {},
					lualine_z = {},
					lualine_c = {},
					lualine_x = {},
				},
			}

			local function L(c)
				table.insert(config.sections.lualine_c, c)
			end
			local function R(c)
				table.insert(config.sections.lualine_x, c)
			end

			-- ══════════════════════════════════════════════════════════════
			--  LEFT SIDE
			-- ══════════════════════════════════════════════════════════════

			-- Outer left rounded cap (bg → mode-dim)
			L({
				function()
					return ""
				end,
				padding = { left = 0, right = 0 },
				color = function()
					return { fg = mode_dim(), bg = s.bg }
				end,
			})

			-- Mode icon inside dim-tinted pill
			L({
				function()
					local icons = {
						n = "󰣆",
						i = "",
						v = "󰈈",
						V = "󰈈",
						[""] = "󰈈",
						c = "",
						R = "󰛔",
						Rv = "󰛔",
						s = "",
						S = "",
						t = "",
						["!"] = "",
						no = "󰣆",
						ic = "",
						cv = "",
						ce = "",
						r = "󰆾",
						rm = "󰆾",
						["r?"] = "󰆾",
					}
					return icons[vim.fn.mode()] or "󰣆"
				end,
				padding = { left = 1, right = 0 },
				color = function()
					return { fg = mode_color(), bg = mode_dim(), gui = "bold" }
				end,
			})

			-- Mode label text
			L({
				function()
					local labels = {
						n = "NORMAL",
						i = "INSERT",
						v = "VISUAL",
						V = "V·LINE",
						[""] = "V·BLOCK",
						c = "COMMAND",
						R = "REPLACE",
						Rv = "V·REPL",
						s = "SELECT",
						S = "S·LINE",
						t = "TERMINAL",
						["!"] = "SHELL",
						no = "PENDING",
						ic = "I·COMPL",
						cv = "EX",
						ce = "EX·NOR",
						r = "PROMPT",
						rm = "MORE",
						["r?"] = "CONFIRM",
					}
					return labels[vim.fn.mode()] or "NORMAL"
				end,
				padding = { left = 1, right = 1 },
				color = function()
					return { fg = mode_color(), bg = mode_dim(), gui = "bold" }
				end,
			})

			-- dim-pill → bright accent arrow
			L({
				function()
					return ""
				end,
				padding = { left = 0, right = 0 },
				color = function()
					return { fg = mode_color(), bg = mode_dim() }
				end,
			})

			-- Tiny Neovim glyph in full-brightness accent
			L({
				function()
					return " 󰖟 "
				end,
				padding = { left = 0, right = 0 },
				color = function()
					return { fg = s.bg_dark, bg = mode_color(), gui = "bold" }
				end,
			})

			-- Bright accent → git zone
			L({
				function()
					return ""
				end,
				padding = { left = 0, right = 0 },
				color = function()
					return { fg = mode_color(), bg = s.bg_mid }
				end,
			})

			-- Git branch
			L({
				"branch",
				icon = { "", color = { fg = s.magenta, bg = s.bg_mid } },
				padding = { left = 1, right = 0 },
				color = { fg = s.fg_dim, bg = s.bg_mid, gui = "italic" },
			})

			-- Git diff
			L({
				"diff",
				symbols = { added = "  ", modified = "  ", removed = "  " },
				diff_color = {
					added = { fg = s.green, bg = s.bg_mid },
					modified = { fg = s.yellow, bg = s.bg_mid },
					removed = { fg = s.red, bg = s.bg_mid },
				},
				cond = conditions.med,
				padding = { left = 2, right = 1 },
			})

			-- git zone → bg
			L({
				function()
					return ""
				end,
				padding = { left = 0, right = 0 },
				color = { fg = s.bg_mid, bg = s.bg },
			})

			-- File icon (devicons color)
			L({
				function()
					local fname = vim.fn.expand("%:t")
					if fname == "" then
						return "  󰈙"
					end
					local ok, devicons = pcall(require, "nvim-web-devicons")
					if not ok then
						return "  󰈙"
					end
					local icon = devicons.get_icon(fname, vim.fn.expand("%:e"), { default = true })
					return "  " .. (icon or "󰈙")
				end,
				padding = { left = 0, right = 0 },
				color = function()
					local fname = vim.fn.expand("%:t")
					local ok, devicons = pcall(require, "nvim-web-devicons")
					if ok and fname ~= "" then
						local _, color = devicons.get_icon_color(fname, vim.fn.expand("%:e"), { default = true })
						if color then
							return { fg = color, bg = s.bg }
						end
					end
					return { fg = s.blue, bg = s.bg }
				end,
			})

			-- Filename (smart truncation)
			L({
				function()
					local path = vim.fn.expand("%:~:.")
					if path == "" then
						return "  [scratch]"
					end
					if #path > 38 then
						local parts = vim.split(path, "/")
						if #parts > 2 then
							return " …/" .. parts[#parts - 1] .. "/" .. parts[#parts]
						end
					end
					return " " .. path
				end,
				cond = conditions.buffer_not_empty,
				color = { fg = s.fg, bg = s.bg, gui = "bold" },
				padding = { left = 1, right = 0 },
			})

			-- Modified / readonly indicator
			L({
				function()
					if vim.bo.modified then
						return "  ●"
					end
					if vim.bo.readonly then
						return "  "
					end
					return ""
				end,
				color = function()
					if vim.bo.modified then
						return { fg = s.orange, bg = s.bg }
					end
					return { fg = s.red, bg = s.bg }
				end,
				padding = { left = 0, right = 2 },
			})

			-- Diagnostics
			L({
				"diagnostics",
				sources = { "nvim_diagnostic" },
				symbols = { error = "  ", warn = "  ", info = "  ", hint = " 󰌵 " },
				diagnostics_color = {
					error = { fg = s.red },
					warn = { fg = s.yellow },
					info = { fg = s.cyan },
					hint = { fg = s.teal },
				},
				update_in_insert = false,
				padding = { left = 0, right = 1 },
			})

			-- Flexible center fill
			L({
				function()
					return "%="
				end,
				color = { bg = s.bg },
			})

			-- ══════════════════════════════════════════════════════════════
			--  RIGHT SIDE
			-- ══════════════════════════════════════════════════════════════

			-- LSP active clients
			R({
				function()
					local buf_ft = vim.api.nvim_buf_get_option(0, "filetype")
					local clients = vim.lsp.get_clients({ bufnr = 0 })
					local names = {}
					for _, c in ipairs(clients) do
						local ft = c.config.filetypes
						if ft and vim.fn.index(ft, buf_ft) ~= -1 then
							table.insert(names, c.name)
						end
					end
					if #names == 0 then
						return "󰅙 no lsp"
					end
					return "󱙵 " .. table.concat(names, " · ")
				end,
				cond = conditions.wide,
				color = { fg = s.fg_ghost, bg = s.bg },
				padding = { left = 1, right = 2 },
			})

			-- bg → mid
			R({
				function()
					return ""
				end,
				padding = { left = 0, right = 0 },
				color = { fg = s.bg_mid, bg = s.bg },
			})

			-- Filetype
			R({
				"filetype",
				icons_enabled = true,
				padding = { left = 1, right = 1 },
				color = { fg = s.cyan, bg = s.bg_mid, gui = "bold" },
			})

			-- mid → deep
			R({
				function()
					return ""
				end,
				padding = { left = 0, right = 0 },
				color = { fg = s.blue_deep, bg = s.bg_mid },
			})

			-- Encoding + fileformat
			R({
				function()
					local enc = (vim.bo.fenc ~= "" and vim.bo.fenc) or vim.o.enc
					local fmt = vim.bo.fileformat
					local icon = fmt == "unix" and "" or fmt == "dos" and "" or ""
					return icon .. " " .. enc:upper()
				end,
				cond = conditions.wide,
				color = { fg = s.fg_dim, bg = s.blue_deep, gui = "bold" },
				padding = { left = 1, right = 1 },
			})

			-- deep → blue
			R({
				function()
					return ""
				end,
				padding = { left = 0, right = 0 },
				color = { fg = s.blue, bg = s.blue_deep },
			})

			-- Mini scrollbar + percent
			R({
				function()
					local cur = vim.fn.line(".")
					local total = vim.fn.line("$")
					local pct = math.floor(cur / total * 100)
					local bars = { "▁", "▂", "▃", "▄", "▅", "▆", "▇", "█" }
					local bar = bars[math.max(1, math.ceil(pct / 100 * #bars))]
					return bar .. " " .. tostring(pct) .. "％"
				end,
				color = { fg = s.bg_dark, bg = s.blue, gui = "bold" },
				padding = { left = 1, right = 0 },
			})

			-- blue → bright-blue
			R({
				function()
					return ""
				end,
				padding = { left = 0, right = 0 },
				color = { fg = s.blue_bright, bg = s.blue },
			})

			-- Line:Col in the brightest cap
			R({
				function()
					return string.format(" %d:%-2d", vim.fn.line("."), vim.fn.col("."))
				end,
				color = { fg = s.bg_dark, bg = s.blue_bright, gui = "bold" },
				padding = { left = 0, right = 1 },
			})

			-- Outer right rounded cap
			R({
				function()
					return ""
				end,
				padding = { left = 0, right = 0 },
				color = { fg = s.blue_bright, bg = s.bg },
			})

			return config
		end,
	},
}
