-- Hearth starter dashboard via goolord/alpha-nvim.
-- Falls back silently if the plugin isn't installed yet (offline-safe).
return {
	{
		"goolord/alpha-nvim",
		event = "VimEnter",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			if vim.fn.argc() > 0 then
				return -- opened with a file/args, skip the dashboard
			end

			local ok, alpha = pcall(require, "alpha")
			if not ok then
				return -- not installed yet; install via :Lazy
			end
			local dash = require("alpha.themes.dashboard")

			local nvim_version = vim.version().major
				.. "." .. vim.version().minor
				.. "." .. vim.version().patch

			local function btn(shortcut, label, keymap)
				local b = dash.button(keymap, " " .. label)
				b.opts.hl = "AlphaButtons"
				b.opts.hl_shortcut = "AlphaShortcut"
				return b
			end

			dash.section.header = {
				type = "group",
				val = {
					{ type = "text", val = { "" } },
					{ type = "text", val = {
						"  ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄  ",
						" ▄████████████████████▄ ",
						"▄██████████████████████▄",
						" ▀████████████████████▀ ",
						"   ▀████████████████▀   ",
						"     ▀████████████▀     ",
						"       ▀████████▀       ",
						"         ▀████▀         ",
						"           ▀▀           ",
					}, opts = { position = "center", hl = "AlphaHeart" } },
					{ type = "text", val = { "" } },
					{ type = "text", val = {
						"▄▄▃▃▄▄▄▄▄▅▇█▆▄▃▄▄▅▅▅▅▅▅▅▅▅▅▅▅▅▅▅▅",
						"▅▄▄▃▃▄▄▄▄▄▅▇█▆▄▃▄▄▅▅▅▅▅▅▅▅▅▅▅▅▅▅▅▅",
					}, opts = { position = "center", hl = "AlphaEcg" } },
					{ type = "text", val = { "" } },
					{ type = "text", val = {
						"█   █ █████  ██   ████  █████ █   █",
						"█   █ █     █  █  █   █   █   █   █",
						"█████ █████ █████ ████    █   █████",
						"█   █ █     █  █  █  █    █   █   █",
						"█   █ █████ █  █  █   █   █   █   █",
					}, opts = { position = "center", hl = "AlphaWordmark" } },
					{ type = "text", val = { "" } },
				},
			}

			dash.section.buttons.val = {
				btn("f", " find files", "<leader>pf"),
				btn("F", " find all", "<leader>pF"),
				btn("r", " recent files", "<leader>fo"),
				btn("g", " live grep", "<leader>L"),
				btn("b", " buffers", "<leader>b"),
				btn("n", " new file", ":ene <BAR> startinsert"),
				btn("q", " quit", ":qa<CR>"),
			}

			local oldfiles = (vim.v.oldfiles or {})
			local recent = nil
			if #oldfiles > 0 then
				local items = {}
				for _, f in ipairs(oldfiles) do
					if #items >= 5 then
						break
					end
					local path = vim.fn.fnameescape((f:gsub("^~", vim.fn.expand("$HOME"))))
					items[#items + 1] = {
						type = "button",
						val = "  " .. vim.fn.fnamemodify(f, ":h"):gsub("^" .. vim.fn.expand("$HOME"), "~") .. "/" .. vim.fn.fnamemodify(f, ":t"),
						opts = { hl = "AlphaMruFilename", position = "center", width = 50 },
						on_press = function()
							vim.cmd.edit(path)
						end,
					}
				end
				recent = {
					type = "group",
					val = {
						{ type = "padding", val = 3 },
						{ type = "text", val = "  RECENT ", opts = { hl = "AlphaMru", position = "center" } },
						{ type = "group", val = items, opts = { spacing = 0 } },
					},
				}
			end

			dash.section.footer.val = {
				"  " .. vim.fn.hostname() .. "  ·  neovim " .. nvim_version,
				"",
			}

			dash.config.layout = {
				{ type = "padding", val = 3 },
				{ type = "group", val = {
					dash.section.header,
					{ type = "padding", val = 2 },
					dash.section.buttons,
				} },
			}

			if recent then
				local layout = dash.config.layout[2].val
				layout[#layout + 1] = recent
				layout[#layout + 1] = { type = "padding", val = 2 }
			end

			dash.config.layout[#dash.config.layout + 1] = { type = "padding", val = 1 }
			dash.config.layout[#dash.config.layout + 1] = dash.section.footer

			alpha.setup(dash.config)

			local hl = {
				{ "AlphaHeader",          { fg = "#ffaf4d" } },
				{ "AlphaHeaderHighlight", { fg = "#f5ead2", bold = true } },
				{ "AlphaHeart",           { fg = "#ffaf4d" } },
				{ "AlphaEcg",             { fg = "#4bc5af" } },
				{ "AlphaWordmark",        { fg = "#f5ead2", bold = true } },
				{ "AlphaFooter",          { fg = "#8f7e5c" } },
				{ "AlphaButtons",         { fg = "#d6c7a2" } },
				{ "AlphaShortcut",        { fg = "#ffaf4d" } },
				{ "AlphaKeyPrefix",       { fg = "#f58fa7", bold = true } },
				{ "AlphaMru",             { fg = "#ffaf4d", bold = true } },
				{ "AlphaMruFilename",     { fg = "#d6c7a2" } },
				{ "AlphaPrompt",          { fg = "#4bc5af" } },
				{ "AlphaQuote",           { fg = "#8f7e5c" } },
			}
			for _, h in ipairs(hl) do
				vim.api.nvim_set_hl(0, h[1], h[2])
			end
		end,
	},
}