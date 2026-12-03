return {
	{
		"ThePrimeagen/harpoon",
		event = "VeryLazy",
		config = function()
			local mark = require("harpoon.mark")
			local ui = require("harpoon.ui")

			vim.keymap.set("n", "<leader>s", mark.add_file, { desc = "Harpoon: add file" })
			vim.keymap.set("n", "<C-e>", ui.toggle_quick_menu, { desc = "Harpoon: quick menu" })

			for i, key in ipairs({ "j", "k", "l", "n" }) do
				vim.keymap.set("n", "<C-" .. key .. ">", function()
					ui.nav_file(i)
				end, { desc = "Harpoon: nav file " .. tostring(i) })
			end
		end,
	},
	{ "normen/vim-pio", event = "VeryLazy" },
}