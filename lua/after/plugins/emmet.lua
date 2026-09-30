-- Emmet — type `div.container>ul>li*3<Tab>` and get the whole tree.
-- The single biggest markup-shortcut in existence; built for fast landing pages.
return {
	{
		"mattn/emmet-vim",
		ft = {
			"html",
			"htmldjango",
			"j2",
			"xml",
			"css",
			"scss",
			"sass",
			"vue",
			"svelte",
			"javascriptreact",
			"typescriptreact",
		},
		config = function()
			vim.g.user_emmet_mode = "inv"
			vim.g.user_emmet_leader_key = "<C-y>"
			local web = {
				"html", "htmldjango", "j2", "xml", "css", "scss", "sass",
				"vue", "svelte", "javascriptreact", "typescriptreact",
			}
			vim.api.nvim_create_autocmd("FileType", {
				pattern = web,
				callback = function()
					vim.keymap.set("i", "<Tab>", "<C-y>,", { buffer = true, desc = "Emmet expand" })
				end,
			})
		end,
	},
}