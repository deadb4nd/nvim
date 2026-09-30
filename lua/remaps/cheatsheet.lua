-- ────────────────────────────────────────────────────────────────────────
--  CHEATSHEET — floating window listing every keymap that carries a `desc`
--  or a Lua callback (user maps, LSP maps, plugin maps). Any future keymap
--  using `desc = "..."` shows up here automatically. Close with q / <Esc>.
-- ────────────────────────────────────────────────────────────────────────

local M = {}

local MODES = {
	{ key = "n", label = "NORMAL" },
	{ key = "v", label = "VISUAL" },
	{ key = "i", label = "INSERT" },
	{ key = "t", label = "TERMINAL" },
}

local function fmt_lhs(lhs)
	lhs = lhs:gsub("^<Space>", "SPC")
	lhs = lhs:gsub("^<C%-", "C-")
	return lhs
end

-- Collect mappings from a map list; keep only the ones a user would care about.
local function collect(maps, out, seen)
	for _, m in ipairs(maps) do
		local desc = m.desc
		if (desc and desc ~= "") or m.callback then
			desc = desc or (m.callback and "custom action" or "")
			local key = m.lhs .. "|" .. (m.rhs or "") .. "|" .. desc
			if not seen[key] then
				seen[key] = true
				table.insert(out, { lhs = fmt_lhs(m.lhs), desc = desc, where = m.buffer and "buf" or "" })
			end
		end
	end
end

M.open = function()
	local lines = { "MODE: key              description" }
	local seen = {}
	local entries = {}

	for _, mode in ipairs(MODES) do
		local out = {}
		collect(vim.api.nvim_get_keymap(mode.key), out, seen)
		-- buffer-local maps (LSP maps like gd/gr get attached per buffer)
		collect(vim.api.nvim_buf_get_keymap(0, mode.key), out, seen)
		if #out > 0 then
			table.sort(out, function(a, b)
				if a.where ~= b.where then
					return a.where == "buf"
				end
				return a.lhs < b.lhs
			end)
			table.insert(entries, { label = mode.label, items = out })
		end
	end

	local width = math.max(60, math.min(96, vim.o.columns - 6))
	local body_cols = width - 6
	local rhs_pad = 32

	for _, grp in ipairs(entries) do
		table.insert(lines, "")
		table.insert(lines, "── " .. grp.label .. " " .. string.rep("─", math.max(0, width - 6 - 4 - #grp.label)))
		for _, it in ipairs(grp.items) do
			local prefix = it.where == "buf" and "\t" or ""
			local lhs = prefix .. it.lhs
			local pad = math.max(1, rhs_pad - #lhs)
			local desc = it.desc
			local space_for_desc = body_cols - rhs_pad
			if #desc > space_for_desc then
				desc = desc:sub(1, space_for_desc - 1) .. "…"
			end
			table.insert(lines, " " .. lhs .. string.rep(" ", pad) .. desc)
		end
	end

	table.insert(lines, "")
	table.insert(lines, " q / <Esc>  close")

	local h = math.min(#lines, vim.o.lines - 8)
	if h < 1 then
		h = 1
	end
	local w = width
	local row = math.floor((vim.o.lines - h) / 2)
	local col = math.floor((vim.o.columns - w) / 2)

	local buf = vim.api.nvim_create_buf(false, true)
	vim.bo[buf].bufhidden = "wipe"
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
	vim.bo[buf].modifiable = false

	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		row = row,
		col = col,
		width = w,
		height = h,
		style = "minimal",
		border = "rounded",
		title = "  Cheatsheet ",
		title_pos = "center",
	})
	if not win then
		vim.api.nvim_buf_delete(buf, { force = true })
		return
	end

	local bopts = { buffer = buf, nowait = true, silent = true }
	vim.keymap.set("n", "q", "<cmd>close<CR>", bopts)
	vim.keymap.set("n", "<Esc>", "<cmd>close<CR>", bopts)
	vim.defer_fn(function()
		vim.api.nvim_win_set_cursor(0, { 1, 0 })
	end, 5)
end

return M