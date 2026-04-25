return {
	-- {
	-- 	"nvim-lualine/lualine.nvim",
	-- 	dependencies = { "nvim-tree/nvim-web-devicons" },
	-- 	opts = function()
	-- 		-- ══════════════════════════════════════════════════════════════
	-- 		--  Color extraction — reads from the active colorscheme at
	-- 		--  runtime so this file works with any theme.
	-- 		-- ══════════════════════════════════════════════════════════════
	--
	-- 		--- Return the fg or bg hex of a highlight group, with fallbacks.
	-- 		local function hl(group, attr, fallback)
	-- 			local ok, result = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
	-- 			if ok and result and result[attr] then
	-- 				return string.format("#%06x", result[attr])
	-- 			end
	-- 			return fallback or "NONE"
	-- 		end
	--
	-- 		--- Build the color palette lazily so it is evaluated after the
	-- 		--- colorscheme has loaded (opts runs before the first render).
	-- 		local function palette()
	-- 			local normal_bg  = hl("Normal", "bg", "#1e1e2e")
	-- 			local normal_fg  = hl("Normal", "fg", "#cdd6f4")
	-- 			local comment_fg = hl("Comment", "fg", "#585b70")
	-- 			local float_bg   = hl("NormalFloat", "bg", normal_bg)
	-- 			local pmenu_bg   = hl("Pmenu", "bg", float_bg)
	--
	-- 			-- Semantic accent colors — prefer DiagnosticXxx which every
	-- 			-- theme defines; fall back to sane universals.
	-- 			local blue       = hl("Function", "fg", hl("DiagnosticInfo", "fg", "#89b4fa"))
	-- 			local green      = hl("DiagnosticOk", "fg", hl("String", "fg", "#a6e3a1"))
	-- 			local magenta    = hl("Statement", "fg", hl("Keyword", "fg", "#cba6f7"))
	-- 			local purple     = hl("Special", "fg", hl("Tag", "fg", "#b4befe"))
	-- 			local orange     = hl("DiagnosticWarn", "fg", hl("WarningMsg", "fg", "#fab387"))
	-- 			local red        = hl("DiagnosticError", "fg", hl("ErrorMsg", "fg", "#f38ba8"))
	-- 			local yellow     = hl("DiagnosticWarn", "fg", hl("Type", "fg", "#f9e2af"))
	-- 			local cyan       = hl("DiagnosticHint", "fg", hl("PreProc", "fg", "#89dceb"))
	-- 			local teal       = hl("DiagnosticInfo", "fg", cyan)
	--
	-- 			-- Surface tones — derive from Normal bg with manual steps if
	-- 			-- the theme doesn't expose explicit float / pmenu colours.
	-- 			local bg         = normal_bg
	-- 			local bg_dark    = float_bg
	-- 			local bg_mid     = pmenu_bg
	--
	-- 			-- "dim" versions for mode indicator backgrounds: we use the
	-- 			-- selection / visual highlight when available.
	-- 			local visual_bg  = hl("Visual", "bg", bg_mid)
	--
	-- 			return {
	-- 				bg          = bg,
	-- 				bg_dark     = bg_dark,
	-- 				bg_mid      = bg_mid,
	-- 				fg          = normal_fg,
	-- 				fg_dim      = hl("NonText", "fg", comment_fg),
	-- 				fg_ghost    = comment_fg,
	-- 				blue        = blue,
	-- 				blue_bright = hl("Function", "fg", blue),
	-- 				blue_deep   = hl("MatchParen", "bg", visual_bg),
	-- 				blue_muted  = visual_bg,
	-- 				cyan        = cyan,
	-- 				teal        = teal,
	-- 				green       = green,
	-- 				magenta     = magenta,
	-- 				purple      = purple,
	-- 				orange      = orange,
	-- 				red         = red,
	-- 				yellow      = yellow,
	-- 				-- dim backgrounds (used behind mode text)
	-- 				green_dim   = hl("DiffAdd", "bg", visual_bg),
	-- 				magenta_dim = visual_bg,
	-- 				purple_dim  = visual_bg,
	-- 				orange_dim  = hl("DiffChange", "bg", visual_bg),
	-- 				red_dim     = hl("DiffDelete", "bg", visual_bg),
	-- 				yellow_dim  = visual_bg,
	-- 				cyan_deep   = visual_bg,
	-- 			}
	-- 		end
	--
	-- 		-- ── Mode helpers ──────────────────────────────────────────────
	--
	-- 		local function mode_accent(s)
	-- 			local map = {
	-- 				n = s.blue,
	-- 				i = s.green,
	-- 				v = s.magenta,
	-- 				V = s.magenta,
	-- 				[""] = s.purple,
	-- 				c = s.orange,
	-- 				R = s.red,
	-- 				Rv = s.red,
	-- 				["s"] = s.yellow,
	-- 				S = s.yellow,
	-- 				t = s.teal,
	-- 				["!"] = s.red,
	-- 				no = s.blue,
	-- 				ic = s.yellow,
	-- 				cv = s.red,
	-- 				ce = s.red,
	-- 				r = s.cyan,
	-- 				rm = s.cyan,
	-- 				["r?"] = s.cyan,
	-- 			}
	-- 			return map[vim.fn.mode()] or s.blue
	-- 		end
	--
	-- 		local function mode_surface(s)
	-- 			local map = {
	-- 				n = s.blue_muted,
	-- 				i = s.green_dim,
	-- 				v = s.magenta_dim,
	-- 				V = s.magenta_dim,
	-- 				[""] = s.purple_dim,
	-- 				c = s.orange_dim,
	-- 				R = s.red_dim,
	-- 				Rv = s.red_dim,
	-- 				["s"] = s.yellow_dim,
	-- 				S = s.yellow_dim,
	-- 				t = s.cyan_deep,
	-- 				["!"] = s.red_dim,
	-- 				no = s.blue_muted,
	-- 				ic = s.yellow_dim,
	-- 				cv = s.red_dim,
	-- 				ce = s.red_dim,
	-- 				r = s.cyan_deep,
	-- 				rm = s.cyan_deep,
	-- 				["r?"] = s.cyan_deep,
	-- 			}
	-- 			return map[vim.fn.mode()] or s.blue_muted
	-- 		end
	--
	-- 		local mode_icons = {
	-- 			n = "󰣆",
	-- 			i = "",
	-- 			v = "󰈈",
	-- 			V = "󰈈",
	-- 			[""] = "󰈈",
	-- 			c = "",
	-- 			R = "󰛔",
	-- 			Rv = "󰛔",
	-- 			["s"] = "",
	-- 			S = "",
	-- 			t = "",
	-- 			["!"] = "",
	-- 			no = "󰣆",
	-- 			ic = "",
	-- 			cv = "",
	-- 			ce = "",
	-- 			r = "󰆾",
	-- 			rm = "󰆾",
	-- 			["r?"] = "󰆾",
	-- 		}
	--
	-- 		local mode_labels = {
	-- 			n = "NORMAL",
	-- 			i = "INSERT",
	-- 			v = "VISUAL",
	-- 			V = "V·LINE",
	-- 			[""] = "V·BLOCK",
	-- 			c = "COMMAND",
	-- 			R = "REPLACE",
	-- 			Rv = "V·REPL",
	-- 			["s"] = "SELECT",
	-- 			S = "S·LINE",
	-- 			t = "TERMINAL",
	-- 			["!"] = "SHELL",
	-- 			no = "PENDING",
	-- 			ic = "I·COMPL",
	-- 			cv = "EX",
	-- 			ce = "EX·NOR",
	-- 			r = "PROMPT",
	-- 			rm = "MORE",
	-- 			["r?"] = "CONFIRM",
	-- 		}
	--
	-- 		local conditions = {
	-- 			buffer_not_empty = function() return vim.fn.empty(vim.fn.expand("%:t")) ~= 1 end,
	-- 			wide             = function() return vim.fn.winwidth(0) > 85 end,
	-- 			med              = function() return vim.fn.winwidth(0) > 65 end,
	-- 		}
	--
	-- 		-- ── Build config ──────────────────────────────────────────────
	--
	-- 		-- We wrap the whole thing in a function so `palette()` is called
	-- 		-- on every render and always reflects the current colorscheme.
	-- 		local function s() return palette() end
	--
	-- 		local config = {
	-- 			options = {
	-- 				component_separators = "",
	-- 				section_separators = { left = "", right = "" },
	-- 				theme = {
	-- 					normal   = { c = { fg = s().fg_dim, bg = s().bg } },
	-- 					inactive = { c = { fg = s().fg_ghost, bg = s().bg_dark } },
	-- 				},
	-- 				disabled_filetypes = {
	-- 					statusline = {
	-- 						"dashboard", "alpha", "starter", "neo-tree",
	-- 						"NvimTree", "Trouble", "lazy", "mason",
	-- 					},
	-- 				},
	-- 				globalstatus = true,
	-- 				always_divide_middle = true,
	-- 			},
	-- 			sections = {
	-- 				lualine_a = {},
	-- 				lualine_b = {},
	-- 				lualine_y = {},
	-- 				lualine_z = {},
	-- 				lualine_c = {},
	-- 				lualine_x = {},
	-- 			},
	-- 			inactive_sections = {
	-- 				lualine_a = {},
	-- 				lualine_b = {},
	-- 				lualine_y = {},
	-- 				lualine_z = {},
	-- 				lualine_c = {},
	-- 				lualine_x = {},
	-- 			},
	-- 		}
	--
	-- 		local function L(c) table.insert(config.sections.lualine_c, c) end
	-- 		local function R(c) table.insert(config.sections.lualine_x, c) end
	--
	-- 		-- ══════════════════════════════════════════════════════════════
	-- 		--  LEFT SIDE
	-- 		-- ══════════════════════════════════════════════════════════════
	--
	-- 		-- Leading powerline cap
	-- 		L({
	-- 			function() return "" end,
	-- 			padding = { left = 0, right = 0 },
	-- 			color = function() return { fg = mode_surface(s()), bg = s().bg } end,
	-- 		})
	--
	-- 		-- Mode icon
	-- 		L({
	-- 			function() return mode_icons[vim.fn.mode()] or "󰣆" end,
	-- 			padding = { left = 1, right = 0 },
	-- 			color = function()
	-- 				local p = s()
	-- 				return { fg = mode_accent(p), bg = mode_surface(p), gui = "bold" }
	-- 			end,
	-- 		})
	--
	-- 		-- Mode label
	-- 		L({
	-- 			function() return mode_labels[vim.fn.mode()] or "NORMAL" end,
	-- 			padding = { left = 1, right = 1 },
	-- 			color = function()
	-- 				local p = s()
	-- 				return { fg = mode_accent(p), bg = mode_surface(p), gui = "bold" }
	-- 			end,
	-- 		})
	--
	-- 		-- Mode → globe separator
	-- 		L({
	-- 			function() return "" end,
	-- 			padding = { left = 0, right = 0 },
	-- 			color = function()
	-- 				local p = s()
	-- 				return { fg = mode_accent(p), bg = mode_surface(p) }
	-- 			end,
	-- 		})
	--
	-- 		-- Globe pill (accent)
	-- 		L({
	-- 			function() return " 󰖟 " end,
	-- 			padding = { left = 0, right = 0 },
	-- 			color = function()
	-- 				local p = s()
	-- 				return { fg = p.bg_dark, bg = mode_accent(p), gui = "bold" }
	-- 			end,
	-- 		})
	--
	-- 		-- Accent → bg_mid
	-- 		L({
	-- 			function() return "" end,
	-- 			padding = { left = 0, right = 0 },
	-- 			color = function()
	-- 				local p = s()
	-- 				return { fg = mode_accent(p), bg = p.bg_mid }
	-- 			end,
	-- 		})
	--
	-- 		-- Git branch
	-- 		L({
	-- 			"branch",
	-- 			icon = { "", color = function() return { fg = s().magenta, bg = s().bg_mid } end },
	-- 			padding = { left = 1, right = 0 },
	-- 			color = function()
	-- 				local p = s(); return { fg = p.fg_dim, bg = p.bg_mid, gui = "italic" }
	-- 			end,
	-- 		})
	--
	-- 		-- Git diff
	-- 		L({
	-- 			"diff",
	-- 			symbols = { added = "  ", modified = "  ", removed = "  " },
	-- 			diff_color = {
	-- 				added    = function() return { fg = s().green, bg = s().bg_mid } end,
	-- 				modified = function() return { fg = s().yellow, bg = s().bg_mid } end,
	-- 				removed  = function() return { fg = s().red, bg = s().bg_mid } end,
	-- 			},
	-- 			cond = conditions.med,
	-- 			padding = { left = 2, right = 1 },
	-- 		})
	--
	-- 		-- bg_mid → bg
	-- 		L({
	-- 			function() return "" end,
	-- 			padding = { left = 0, right = 0 },
	-- 			color = function()
	-- 				local p = s(); return { fg = p.bg_mid, bg = p.bg }
	-- 			end,
	-- 		})
	--
	-- 		-- File icon
	-- 		L({
	-- 			function()
	-- 				local fname = vim.fn.expand("%:t")
	-- 				if fname == "" then return "  󰈙" end
	-- 				local ok, devicons = pcall(require, "nvim-web-devicons")
	-- 				if not ok then return "  󰈙" end
	-- 				local icon = devicons.get_icon(fname, vim.fn.expand("%:e"), { default = true })
	-- 				return "  " .. (icon or "󰈙")
	-- 			end,
	-- 			padding = { left = 0, right = 0 },
	-- 			color = function()
	-- 				local fname = vim.fn.expand("%:t")
	-- 				local ok, devicons = pcall(require, "nvim-web-devicons")
	-- 				if ok and fname ~= "" then
	-- 					local _, color = devicons.get_icon_color(fname, vim.fn.expand("%:e"), { default = true })
	-- 					if color then return { fg = color, bg = s().bg } end
	-- 				end
	-- 				return { fg = s().blue, bg = s().bg }
	-- 			end,
	-- 		})
	--
	-- 		-- File path
	-- 		L({
	-- 			function()
	-- 				local path = vim.fn.expand("%:~:.")
	-- 				if path == "" then return "  [scratch]" end
	-- 				if #path > 38 then
	-- 					local parts = vim.split(path, "/")
	-- 					if #parts > 2 then
	-- 						return " …/" .. parts[#parts - 1] .. "/" .. parts[#parts]
	-- 					end
	-- 				end
	-- 				return " " .. path
	-- 			end,
	-- 			cond = conditions.buffer_not_empty,
	-- 			color = function()
	-- 				local p = s(); return { fg = p.fg, bg = p.bg, gui = "bold" }
	-- 			end,
	-- 			padding = { left = 1, right = 0 },
	-- 		})
	--
	-- 		-- Modified / readonly indicator
	-- 		L({
	-- 			function()
	-- 				if vim.bo.modified then return "  ●" end
	-- 				if vim.bo.readonly then return "  " end
	-- 				return ""
	-- 			end,
	-- 			color = function()
	-- 				local p = s()
	-- 				if vim.bo.modified then return { fg = p.orange, bg = p.bg } end
	-- 				return { fg = p.red, bg = p.bg }
	-- 			end,
	-- 			padding = { left = 0, right = 2 },
	-- 		})
	--
	-- 		-- Diagnostics
	-- 		L({
	-- 			"diagnostics",
	-- 			sources = { "nvim_diagnostic" },
	-- 			symbols = { error = " ", warn = " ", info = " ", hint = "󰌵 " },
	-- 			diagnostics_color = {
	-- 				error = function() return { fg = s().red } end,
	-- 				warn  = function() return { fg = s().yellow } end,
	-- 				info  = function() return { fg = s().cyan } end,
	-- 				hint  = function() return { fg = s().teal } end,
	-- 			},
	-- 			update_in_insert = false,
	-- 			cond = function() return #vim.diagnostic.get(0) > 0 end,
	-- 			padding = { left = 0, right = 1 },
	-- 		})
	--
	-- 		-- Center filler
	-- 		L({
	-- 			function() return "%=" end,
	-- 			color = function() return { bg = s().bg } end,
	-- 		})
	--
	-- 		-- ══════════════════════════════════════════════════════════════
	-- 		--  RIGHT SIDE
	-- 		-- ══════════════════════════════════════════════════════════════
	--
	-- 		-- Macro recording pill
	-- 		R({
	-- 			function()
	-- 				local reg = vim.fn.reg_recording()
	-- 				if reg == "" then return "" end
	-- 				return "  ⏺ " .. reg .. " "
	-- 			end,
	-- 			color = function()
	-- 				local p = s(); return { fg = p.bg_dark, bg = p.red, gui = "bold" }
	-- 			end,
	-- 			padding = { left = 0, right = 0 },
	-- 			cond = function() return vim.fn.reg_recording() ~= "" end,
	-- 		})
	--
	-- 		-- Macro → bg separator
	-- 		R({
	-- 			function()
	-- 				return vim.fn.reg_recording() ~= "" and "" or ""
	-- 			end,
	-- 			color = function()
	-- 				local p = s()
	-- 				if vim.fn.reg_recording() ~= "" then
	-- 					return { fg = p.red, bg = p.bg }
	-- 				end
	-- 				return { fg = p.bg, bg = p.bg }
	-- 			end,
	-- 			padding = { left = 0, right = 1 },
	-- 		})
	--
	-- 		-- LSP status icon
	-- 		R({
	-- 			function()
	-- 				local clients = vim.lsp.get_clients({ bufnr = 0 })
	-- 				return #clients == 0 and "󰅙" or "󱙵"
	-- 			end,
	-- 			color = function()
	-- 				local p = s(); return { fg = p.fg_ghost, bg = p.bg }
	-- 			end,
	-- 			padding = { left = 1, right = 1 },
	-- 		})
	--
	-- 		-- bg → bg_mid
	-- 		R({
	-- 			function() return "" end,
	-- 			padding = { left = 0, right = 0 },
	-- 			color = function()
	-- 				local p = s(); return { fg = p.bg_mid, bg = p.bg }
	-- 			end,
	-- 		})
	--
	-- 		-- Filetype
	-- 		R({
	-- 			"filetype",
	-- 			icons_enabled = true,
	-- 			padding = { left = 1, right = 1 },
	-- 			color = function()
	-- 				local p = s(); return { fg = p.cyan, bg = p.bg_mid, gui = "bold" }
	-- 			end,
	-- 		})
	--
	-- 		-- bg_mid → next zone (skip blue_deep when enc is standard)
	-- 		R({
	-- 			function() return "" end,
	-- 			padding = { left = 0, right = 0 },
	-- 			color = function()
	-- 				local p = s()
	-- 				local enc = (vim.bo.fenc ~= "" and vim.bo.fenc) or vim.o.enc
	-- 				local fmt = vim.bo.fileformat
	-- 				if enc:lower() == "utf-8" and fmt == "unix" then
	-- 					return { fg = p.blue, bg = p.bg_mid }
	-- 				end
	-- 				return { fg = p.blue_deep, bg = p.bg_mid }
	-- 			end,
	-- 		})
	--
	-- 		-- Encoding — only when non-standard
	-- 		R({
	-- 			function()
	-- 				local enc = (vim.bo.fenc ~= "" and vim.bo.fenc) or vim.o.enc
	-- 				local fmt = vim.bo.fileformat
	-- 				local icon = fmt == "unix" and "" or fmt == "dos" and "" or ""
	-- 				return icon .. " " .. enc:upper()
	-- 			end,
	-- 			cond = function()
	-- 				local enc = (vim.bo.fenc ~= "" and vim.bo.fenc) or vim.o.enc
	-- 				local fmt = vim.bo.fileformat
	-- 				return not (enc:lower() == "utf-8" and fmt == "unix")
	-- 			end,
	-- 			color = function()
	-- 				local p = s(); return { fg = p.fg_dim, bg = p.blue_deep, gui = "bold" }
	-- 			end,
	-- 			padding = { left = 1, right = 1 },
	-- 		})
	--
	-- 		-- blue_deep → blue (only when encoding showed)
	-- 		R({
	-- 			function() return "" end,
	-- 			padding = { left = 0, right = 0 },
	-- 			cond = function()
	-- 				local enc = (vim.bo.fenc ~= "" and vim.bo.fenc) or vim.o.enc
	-- 				local fmt = vim.bo.fileformat
	-- 				return not (enc:lower() == "utf-8" and fmt == "unix")
	-- 			end,
	-- 			color = function()
	-- 				local p = s(); return { fg = p.blue, bg = p.blue_deep }
	-- 			end,
	-- 		})
	--
	-- 		-- Scroll percentage + bar
	-- 		R({
	-- 			function()
	-- 				local cur   = vim.fn.line(".")
	-- 				local total = vim.fn.line("$")
	-- 				local pct   = math.floor(cur / total * 100)
	-- 				local bars  = { "▁", "▂", "▃", "▄", "▅", "▆", "▇", "█" }
	-- 				local bar   = bars[math.max(1, math.ceil(pct / 100 * #bars))]
	-- 				return bar .. " " .. tostring(pct) .. "％"
	-- 			end,
	-- 			color = function()
	-- 				local p = s(); return { fg = p.bg_dark, bg = p.blue, gui = "bold" }
	-- 			end,
	-- 			padding = { left = 1, right = 0 },
	-- 		})
	--
	-- 		-- blue → blue_bright separator
	-- 		R({
	-- 			function() return "" end,
	-- 			padding = { left = 0, right = 0 },
	-- 			color = function()
	-- 				local p = s(); return { fg = p.blue_bright, bg = p.blue }
	-- 			end,
	-- 		})
	--
	-- 		-- Cursor position
	-- 		R({
	-- 			function()
	-- 				return string.format(" %d:%-2d", vim.fn.line("."), vim.fn.col("."))
	-- 			end,
	-- 			color = function()
	-- 				local p = s(); return { fg = p.bg_dark, bg = p.blue_bright, gui = "bold" }
	-- 			end,
	-- 			padding = { left = 0, right = 1 },
	-- 		})
	--
	-- 		-- Trailing cap
	-- 		R({
	-- 			function() return "" end,
	-- 			padding = { left = 0, right = 0 },
	-- 			color = function()
	-- 				local p = s(); return { fg = p.blue_bright, bg = p.bg }
	-- 			end,
	-- 		})
	--
	-- 		return config
	-- 	end,
	-- },

	-- ════════════════════════════════════════════════════════════════════
	--  ACTIVE CONFIG — Tokyonight Night, minimal & aesthetic
	-- ════════════════════════════════════════════════════════════════════
	{
		"nvim-lualine/lualine.nvim",
		event        = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config       = function()
			-- Tokyonight Night palette
			local c = {
				bg        = "NONE",
				bg_dark   = "#16161e",
				bg_hl     = "#292e42",
				fg        = "#c0caf5",
				fg_dim    = "#565f89",
				fg_gutter = "#3b4261",
				blue      = "#7aa2f7",
				cyan      = "#7dcfff",
				green     = "#9ece6a",
				magenta   = "#bb9af7",
				orange    = "#ff9e64",
				red       = "#f7768e",
				teal      = "#1abc9c",
				yellow    = "#e0af68",
				purple    = "#9d7cd8",
			}

			local mode_colors = {
				n = c.blue,
				i = c.green,
				v = c.magenta,
				V = c.magenta,
				[""] = c.purple,
				c = c.orange,
				R = c.red,
				t = c.teal,
				s = c.yellow,
				S = c.yellow,
			}

			local mode_icons = {
				n = "󰋜",
				i = "",
				v = "󰈈",
				V = "󰈈",
				[""] = "󰈈",
				c = "",
				R = "",
				t = "",
				s = "",
				S = "",
			}

			local function mc() return mode_colors[vim.fn.mode()] or c.blue end
			local function mi() return mode_icons[vim.fn.mode()] or "󰋜" end

			local function lsp_names()
				local clients = vim.lsp.get_clients({ bufnr = 0 })
				if #clients == 0 then return "" end
				local names = {}
				for _, cl in ipairs(clients) do
					if cl.name ~= "null-ls" and cl.name ~= "copilot" then
						names[#names + 1] = cl.name
					end
				end
				return #names > 0 and ("  " .. table.concat(names, " · ")) or ""
			end

			local function macro_rec()
				local reg = vim.fn.reg_recording()
				return reg ~= "" and ("  " .. reg) or ""
			end

			local function scroll_bar()
				local bars = { "▁", "▂", "▃", "▄", "▅", "▆", "▇", "█" }
				local cur  = vim.fn.line(".")
				local tot  = vim.fn.line("$")
				return bars[math.ceil(cur / tot * #bars)] or bars[1]
			end

			require("lualine").setup({
				options = {
					theme                = "tokyonight",
					component_separators = "",
					section_separators   = { left = "", right = "" },
					globalstatus         = true,
					disabled_filetypes   = {
						statusline = { "dashboard", "alpha", "NvimTree", "lazy", "mason", "toggleterm" },
					},
				},
				sections = {
					-- ── Left ──────────────────────────────────────────
					lualine_a = {
						{
							mi,
							color = function() return { fg = c.bg_dark, bg = mc(), gui = "bold" } end,
							padding = { left = 1, right = 1 },
						},
					},
					lualine_b = {
						{
							"branch",
							icon = { "", color = { fg = c.magenta } },
							color = { fg = c.fg, bg = c.bg_hl },
							padding = { left = 2, right = 1 },
						},
						{
							"diff",
							symbols    = { added = " ", modified = " ", removed = " " },
							diff_color = {
								added    = { fg = c.green },
								modified = { fg = c.yellow },
								removed  = { fg = c.red },
							},
							color      = { bg = c.bg_hl },
							padding    = { left = 1, right = 2 },
						},
					},
					lualine_c = {
						{
							"filetype",
							icon_only = true,
							padding   = { left = 2, right = 0 },
							color     = { bg = c.bg },
						},
						{
							"filename",
							path    = 1,
							symbols = { modified = " ●", readonly = " ", unnamed = " [scratch]" },
							color   = { fg = c.fg, bg = c.bg, gui = "bold" },
							padding = { left = 1, right = 1 },
						},
						{
							"diagnostics",
							sources           = { "nvim_diagnostic" },
							symbols           = { error = " ", warn = " ", info = " ", hint = "󰌵 " },
							diagnostics_color = {
								error = { fg = c.red },
								warn  = { fg = c.yellow },
								info  = { fg = c.cyan },
								hint  = { fg = c.teal },
							},
							color             = { bg = c.bg },
							padding           = { left = 1, right = 1 },
						},
					},

					-- ── Right ─────────────────────────────────────────
					lualine_x = {
						{
							macro_rec,
							color   = { fg = c.red, bg = c.bg, gui = "bold" },
							cond    = function() return vim.fn.reg_recording() ~= "" end,
							padding = { left = 1, right = 1 },
						},
						{
							lsp_names,
							color   = { fg = c.fg_dim, bg = c.bg },
							padding = { left = 0, right = 1 },
						},
					},
					lualine_y = {
						{
							"filetype",
							color   = { fg = c.cyan, bg = c.bg_hl, gui = "bold" },
							padding = { left = 2, right = 2 },
						},
					},
					lualine_z = {
						{
							function()
								return scroll_bar() .. " %l:%c"
							end,
							color = function() return { fg = c.bg_dark, bg = mc(), gui = "bold" } end,
							padding = { left = 1, right = 1 },
						},
					},
				},
				inactive_sections = {
					lualine_a = {},
					lualine_b = {},
					lualine_c = { { "filename", color = { fg = c.fg_dim } } },
					lualine_x = { { "location", color = { fg = c.fg_dim } } },
					lualine_y = {},
					lualine_z = {},
				},
			})
		end,
	},
}
