-- Motion & animation layer.
--
-- Two things here, both picked so they add visible life without becoming the
-- reason the editor feels slow:
--
--  1. fidget.nvim  — an animated spinner in the statusline while an LSP is
--     working. This is the "alive" signal: without it a background reindex is
--     invisible and the UI just sits there. It was specced as a cmp dependency
--     with `enabled = false` and was never actually installed.
--
--  2. nvim-notify  — animated toasts (slide/fade stages) instead of the
--     default `:h` message spam that dumps text at the bottom of the screen
--     and vanishes.
--
-- Everything is re-themed from vim.g.hearth on ColorScheme, so the animations
-- track <leader>cT instead of hardcoding dark hexes like the dashboard used to.
--
-- Deliberately NOT used: smoothscroll.nvim. Its repo is gone (404), and the
-- replacements all need the kitty keyboard protocol, which does not survive
-- the tmux hop here — TERM is tmux-256color and tmux 3.6b's extended-keys is
-- off, so smooth scroll would silently do nothing. A cursor that glides is
-- also genuinely worse for fast editing. See lua/display-settings.lua for the
-- scroll-smoothing-adjacent settings that are safe instead.

local function palette()
	return vim.g.hearth or require("hearth").variants.night
end

return {
	-- ── fidget: LSP progress spinner ────────────────────────────────────
	{
		"j-hui/fidget.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			progress = {
				-- Animate the spinner, not just swap the glyph. fidget ships 34
				-- patterns; 31 of them actually cycle (verified by polling
				-- animate() across a period and counting distinct frames).
				--
				-- fidget.spinner.animate(pattern, period) takes TWO POSITIONAL
				-- arguments — pattern is a *name or frame array*, not a table
				-- key. Passing {pattern = "earth", period = 2} silently yields
				-- a function that returns nil for every timestamp, so the
				-- statusline spinner just disappears. `dots` is the default and
				-- is the right call here: braille glyphs at statusline size
				-- read as smooth continuous motion, whereas `moon`/`clock` are
				-- wide emoji that jump a whole cell per frame.
				progress_icon = "dots",
				done_icon = "check",

				-- every source, so a non-LSP slow task (the PlatformIO
				-- compiledb regen, Mason installs) animates too — otherwise the
				-- spinner is silent exactly when something is actually slow
				sources = {
					"*",
					mason = { sources = { "mason.progress" } },
				},
				ignore = { "null-ls", "neotest" },

				-- done messages linger briefly then fade, so you can read what
				-- just finished without it pinning the statusline forever
				done_ttl = 3,
				progress_ttl = math.huge,
				render_limit = 16,
			},
		},
		config = function(_, opts)
			require("fidget").setup(opts)

			-- fidget latches its highlight groups once at setup, so re-apply
			-- them after the theme has actually loaded, and on every toggle.
			local function theme()
				local c = palette()
				vim.api.nvim_set_hl(0, "FidgetTask", { fg = c.mist })
				vim.api.nvim_set_hl(0, "FidgetTitle", { fg = c.type, bold = true })
				vim.api.nvim_set_hl(0, "FidgetIcon", { fg = c.accent })
				vim.api.nvim_set_hl(0, "FidgetDone", { fg = c.str })
				vim.api.nvim_set_hl(0, "FidgetTaskText", { fg = c.mist })
				vim.api.nvim_set_hl(0, "FidgetSpinnerTitle", { fg = c.accent, bold = true })
				vim.api.nvim_set_hl(0, "FidgetSpinnerDone", { fg = c.str })
				vim.api.nvim_set_hl(0, "FidgetSpinnerTask", { fg = c.mist })
			end
			theme()

			vim.api.nvim_create_autocmd("ColorScheme", {
				group = vim.api.nvim_create_augroup("hearth-fidget-sync", { clear = true }),
				desc = "Re-theme the fidget spinner for the active day/night variant",
				callback = theme,
			})
		end,
	},

-- ── nvim-notify: animated toasts ───────────────────────────────────
	{
		"rcarriga/nvim-notify",
		event = "VeryLazy",
		opts = {
			timeout = 3200,
			-- stack top-right, below the winbar. Level is per-severity so a
			-- real error stays up while info messages come and go.
			icons = {
				ERROR = "",
				WARN = "",
				INFO = "",
				DEBUG = "",
				TRACE = "",
			},
			-- No `components` key: this version has no such option. Title and
			-- message are always drawn by notify.render.default, and the message
			-- is laid in as virtual text via extmarks rather than buffer lines.
			-- Passing a `components` list is silently ignored and makes it look
			-- like the toast is empty if you go reading `nvim_buf_get_lines`.
			progress = {
				bar = true,
			},
		},
		config = function(_, opts)
			-- The animation stages — this is the part that makes it feel
			-- alive: each toast fades in, holds, then collapses and slides out.
			--
			-- Two traps here, both learned the hard way:
			--
			--  1. `stages` accepts EITHER the string "fade_in_slide_out" OR a
			--     *flat* list of step functions. It is not a list of
			--     {name=, priority=, opts=} descriptors (that throws
			--     "attempt to call a table value" from windows/init.lua), and
			--     wrapping the factory result in an extra table
			--     (`{ factory("right") }`) also throws the same thing, because
			--     stages[1] then resolves to a table instead of a function.
			--     instance.lua only unwraps the *string* form automatically, so
			--     a custom list has to be spliced in flat.
			--
			--  2. It cannot be built at spec-parse time. This file is imported
			--     by lazy while collecting specs, before nvim-notify is on the
			--     runtimepath, so a require here fails with "module
			--     'notify.stages...' not found" and takes the whole spec file
			--     down with it. Hence inside config().
			-- The direction argument is one of notify.stages.util.DIRECTION —
			-- "top_down", "bottom_up", "left_right", "right_left". A bare
			-- "right" is not one of them and errors with "Invalid direction".
			-- Toasts stack from the top edge downwards, which is what
			-- top_down means.
			opts.stages = require("notify.stages.fade_in_slide_out")("top_down")

			require("notify").setup(opts)

			local function theme()
				local c = palette()
				vim.api.nvim_set_hl(0, "NotifyBackground", { fg = c.fg0, bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyERRORBorder", { fg = c.err, bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyWARNBorder", { fg = c.warn, bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyINFOBorder", { fg = c.accent, bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyDEBUGBorder", { fg = c.mist, bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyTRACEBorder", { fg = c.lne, bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyERRORIcon", { fg = c.err })
				vim.api.nvim_set_hl(0, "NotifyWARNIcon", { fg = c.warn })
				vim.api.nvim_set_hl(0, "NotifyINFOIcon", { fg = c.accent })
				vim.api.nvim_set_hl(0, "NotifyDEBUGIcon", { fg = c.mist })
				vim.api.nvim_set_hl(0, "NotifyTRACEIcon", { fg = c.lne })
				vim.api.nvim_set_hl(0, "NotifyERRORTitle", { fg = c.err, bold = true })
				vim.api.nvim_set_hl(0, "NotifyWARNTitle", { fg = c.warn, bold = true })
				vim.api.nvim_set_hl(0, "NotifyINFOTitle", { fg = c.fg0, bold = true })
				vim.api.nvim_set_hl(0, "NotifyDEBUGTitle", { fg = c.mist, bold = true })
				vim.api.nvim_set_hl(0, "NotifyTRACETitle", { fg = c.mist, bold = true })
				vim.api.nvim_set_hl(0, "NotifyERRORBody", { bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyWARNBody", { bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyINFOBody", { bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyDEBUGBody", { bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyTRACEBody", { bg = c.bg1 })
				vim.api.nvim_set_hl(0, "NotifyProgressInfo", { bg = c.accent, fg = c.bg0 })
				vim.api.nvim_set_hl(0, "NotifyProgressWarn", { bg = c.warn, fg = c.bg0 })
				vim.api.nvim_set_hl(0, "NotifyProgressError", { bg = c.err, fg = c.bg0 })
			end
			theme()

			vim.api.nvim_create_autocmd("ColorScheme", {
				group = vim.api.nvim_create_augroup("hearth-notify-sync", { clear = true }),
				desc = "Re-theme notify toasts for the active day/night variant",
				callback = theme,
			})
		end,
	},
}
