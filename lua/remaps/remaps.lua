-- ── Cheatsheet: <leader>ch lists every custom keymap in a floating window ──
vim.keymap.set("n", "<leader>ch", require("remaps.cheatsheet").open, { desc = "Open keymap cheatsheet" })

-- ── Diagnostics ──────────────────────────────────────────────────────────
-- Buffer-local LSP diagnostic maps are set on LspAttach (see cmp.lua).
-- This global one is for the extra-wide float popup.
vim.keymap.set("n", "<leader>w", function()
	vim.diagnostic.open_float({
		max_width = 120,
		max_height = 30,
		wrap = true,
		source = true,
	})
end, { desc = "Show full diagnostic error" })

-- ── Terminal escape ─────────────────────────────────────────────────────
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
vim.keymap.set("t", "<C-c>", "<Esc><Esc>", { desc = "Exit terminal mode" })

-- ── Splits ──────────────────────────────────────────────────────────────
vim.keymap.set("n", "<leader>j", "<C-w><C-v><C-w><C-l>", { desc = "Split right" })

-- ── Move lines / keep cursor centered ───────────────────────────────────
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line/selection down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line/selection up" })
vim.keymap.set("n", "J", "mzJ`z", { desc = "Join line, keep cursor" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll down, center cursor" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up, center cursor" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search hit, centered" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Prev search hit, centered" })

-- ── Yank to system clipboard ────────────────────────────────────────────
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

-- ── Netrw (fallback file browser) ───────────────────────────────────────
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "Open netrw" })
vim.api.nvim_create_autocmd("FileType", {
	pattern = "netrw",
	callback = function()
		vim.opt_local.number = true
		vim.opt_local.relativenumber = true
	end,
})

-- ── Go err handling snippet ─────────────────────────────────────────────
vim.keymap.set("n", "<leader>e", "oif err != nil {<CR>}<Esc>Oreturn err<Esc>")