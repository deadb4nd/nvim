return {
	{
		"darwin808/vesper.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			-- Vesper + Apple palette overrides: ultra-muted near-monochrome,
			-- cool steel-blue accent instead of teal, bg deepened a further 20%.
			-- Same philosophy (3 accents max, rest grayscale) but the accent
			-- now reads "premium product" instead of "dev tool".
			transparent = false, -- solid background, easier on the eyes
			dim_inactive = true,
			terminal_colors = true,
			styles = {
				-- no italics anywhere: less visual noise, easier to scan
				comments = {},
				keywords = {},
			},
		},
		config = function(_, opts)
			require("vesper").setup(opts)

			-- Moderate saturation boost on the chromatic syntax colors so each
			-- hue is distinguishable, plus a lightening of the neutral greys
			-- for readability. Bg layer is left untouched.
			local function saturate(hex, amt)
				local r = tonumber(hex:sub(2, 3), 16)
				local g = tonumber(hex:sub(4, 5), 16)
				local b = tonumber(hex:sub(6, 7), 16)
				local mx = math.max(r, g, b)
				local mn = math.min(r, g, b)
				local l = (mx + mn) / 2
				local function push(v)
					return math.max(0, math.min(255, l + (v - l) * (1 + amt)))
				end
				return string.format(
					"#%02x%02x%02x",
					math.floor(push(r)),
					math.floor(push(g)),
					math.floor(push(b))
				)
			end

			local function lighten(hex, amt)
				local function f(v)
					return math.floor(v + (255 - v) * amt)
				end
				return string.format(
					"#%02x%02x%02x",
					f(tonumber(hex:sub(2, 3), 16)),
					f(tonumber(hex:sub(4, 5), 16)),
					f(tonumber(hex:sub(6, 7), 16))
				)
			end

			local palette = require("vesper.palette")
			local chroma = {
				accent1 = true, accent2 = true, accent3 = true,
				bright_accent1 = true, bright_accent2 = true, bright_accent3 = true,
				keyword = true, type = true, number = true, preproc = true,
				func = true, link = true, info = true, cyan = true,
				string = true, git_add = true, green = true,
				error = true, warn = true, git_delete = true, red = true,
				constant = true, orange = true, blue = true,
				bright_red = true, bright_green = true, bright_cyan = true,
				bright_blue = true, bright_orange = true,
			}
			local keep_bg = { bg0 = true, bg1 = true, bg2 = true, bg3 = true, bg4 = true, none = true }
			for name, color in pairs(palette.colors) do
				if type(color) == "string" and color:match("^#%x%x%x%x%x%x$") and not keep_bg[name] then
					if chroma[name] then
						palette.colors[name] = lighten(saturate(color, 0.7), 0.20)
					else
						palette.colors[name] = lighten(color, 0.24)
					end
				end
			end

			-- Deepen the whole background family by 20% (vesper is already
			-- dim, this pushes it comfortably into "late-night" territory).
			-- Registered BEFORE colorscheme() so it re-fires on the event.
			vim.api.nvim_create_autocmd("ColorScheme", {
				pattern = "vesper",
				callback = function()
					local dark = {
						bg0 = "#15140f", -- floats, sidebars, statusline
						bg1 = "#191815", -- editor canvas
						bg2 = "#1e1c19", -- selection, cursorline
						bg3 = "#242320", -- visual, ui elements
						bg4 = "#2b2824", -- subtle highlights
					}
					local hl = {
						Normal       = { bg = dark.bg1 },
						NormalNC     = { bg = dark.bg0 },
						NormalFloat  = { bg = dark.bg0 },
						FloatBorder  = { bg = dark.bg0 },
						FloatTitle   = { bg = dark.bg0 },
						ColorColumn  = { bg = dark.bg2 },
						Cursor       = { bg = dark.bg1 },
						CursorColumn = { bg = dark.bg2 },
						CursorLine   = { bg = dark.bg2 },
						SignColumn   = { bg = dark.bg1 },
						Folded       = { bg = dark.bg2 },
						FoldColumn   = { bg = dark.bg1 },
						Whitespace   = { fg = dark.bg3 },
						SpecialKey   = { fg = dark.bg4 },
						EndOfBuffer  = { fg = dark.bg2 },
						Visual       = { bg = dark.bg3 },
						VisualNOS    = { bg = dark.bg3 },
						Pmenu        = { bg = dark.bg0 },
						PmenuSel     = { bg = dark.bg3 },
						PmenuSbar    = { bg = dark.bg2 },
						PmenuThumb   = { bg = dark.bg4 },
						StatusLine   = { bg = dark.bg0 },
						StatusLineNC = { bg = dark.bg0 },
						TabLine      = { bg = dark.bg0 },
						TabLineFill  = { bg = dark.bg0 },
						TabLineSel   = { bg = dark.bg2 },
						WinBar       = { bg = dark.bg1 },
						WinBarNC     = { bg = dark.bg0 },
						DiffAdd      = { bg = dark.bg2 },
						DiffChange   = { bg = dark.bg2 },
						DiffDelete   = { bg = dark.bg2 },
						DiffText     = { bg = dark.bg3 },
						MatchParen   = { bg = dark.bg4 },
						WildMenu     = { bg = dark.bg3 },
						QuickFixLine = { bg = dark.bg2 },
						debugPC      = { bg = dark.bg2 },
					}
					for group, attrs in pairs(hl) do
						vim.api.nvim_set_hl(0, group, attrs)
					end
				end,
			})

			vim.cmd.colorscheme("vesper")

			-- Type highlights must be visible in every language. Vesper maps
			-- the LSP semantic-token type groups (@lsp.type.*) to muted fg2,
			-- which clangd uses to override treesitter in C/C++ — that's what
			-- made custom types look like grey smudges. Pin every type-ish
			-- group (treesitter + LSP semantic tokens) to the bright type
			-- color so defined types pop in C/C++, Rust, Go, Python, JS, etc.
			local type_fg = palette.colors.type
			local type_groups = {
				"@type", "@type.builtin", "@type.definition", "@type.qualifier",
				"@lsp.type.type", "@lsp.type.struct", "@lsp.type.enum",
				"@lsp.type.enumMember", "@lsp.type.interface", "@lsp.type.class",
				"@lsp.type.typeParameter", "@lsp.type.namespace",
			}
			for _, group in ipairs(type_groups) do
				vim.api.nvim_set_hl(0, group, { fg = type_fg })
			end

			-- Faint guide for the current indentation scope (ibl)
			vim.api.nvim_set_hl(0, "IblScope", { fg = "#2b2824" })
		end,
	},
}
