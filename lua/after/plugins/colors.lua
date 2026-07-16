function ColorMyPencils(color)
	color = color
	vim.cmd.colorscheme(color)

	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

return {
	-- {
	-- 	"navarasu/onedark.nvim",
	-- 	priority = 1000, -- make sure to load this before all the other start plugins
	-- 	config = function()
	-- 		require("onedark").setup({
	-- 			style = "cool",
	-- 		})
	-- 		require("onedark").load()
	-- 	end,
	-- },
	{
		"xiantang/darcula-dark.nvim",
		enabled = false,
		config = function()
			require("darcula").setup({
				theme = "darcula-solid",
				opt = {
					integrations = {
						telescope = false,
						snacks = true,
						lualine = true,
						lsp_semantics_token = true,
						nvim_cmp = true,
						dap_nvim = true,
					},
				},
			})

			-- vim.cmd.colorscheme("darcula-solid") -- good alternative tho

			-- Strip italics from everything except comments
			local function strip_italics()
				for name, _ in pairs(vim.api.nvim_get_hl(0, {})) do
					-- keep comments italic
					if not name:match("^Comment") and not name:match("comment") then
						local hl = vim.api.nvim_get_hl(0, { name = name })
						if hl.italic then
							hl.italic = false
							vim.api.nvim_set_hl(0, name, hl)
						end
					end
				end
			end

			strip_italics()

			-- Re-apply after any future colorscheme reload
			vim.api.nvim_create_autocmd("ColorScheme", {
				pattern = "darcula*",
				callback = strip_italics,
			})
		end,
	},
	{
		"ellisonleao/gruvbox.nvim",
		-- enabled = false,
		config = function()
			require("gruvbox").setup({
				transparent = false, -- Boolean: Sets the background to transparent
				italics = {
					comments = true, -- Boolean: Italicizes comments
					keywords = false, -- Boolean: Italicizes keywords
					functions = false, -- Boolean: Italicizes functions
					strings = false, -- Boolean: Italicizes strings
					variables = false, -- Boolean: Italicizes variables
				},
				overrides = {}, -- A dictionary of group names, can be a function returning a dictionary or a table.
			})
			vim.cmd.colorscheme("gruvbox")
		end,
	},
}
