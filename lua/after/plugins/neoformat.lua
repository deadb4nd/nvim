-- neoformat: an *opt-in* on-demand formatter, kept alongside conform.nvim.
--
-- conform.nvim owns format-on-save (see conform.lua). neoformat is here for
-- the one-off cases conform does not cover well — a whole-directory pass, or
-- a filetype conform has no formatter for.
--
-- `cmd`-triggered rather than a bare string spec: as a bare string lazy loaded
-- it on *every* startup for nothing, since nothing referenced it.
return {
	{
		"sbdchd/neoformat",
		cmd = "Neoformat",
		-- lazy needs an explicit config entrypoint here: with only `opts` and
		-- no `main`/`module`/`dir`, it looks for lua/neoformat.lua, does not
		-- find it, and bails with "Lua module not found for config of
		-- neoformat. Please use a `config()` function instead". neoformat's
		-- entrypoint is lua/neoformat/init.lua, so name it as the module and
		-- hand it the opts, rather than relying on the guess.
		main = "neoformat",
		config = function(_, opts)
			require("neoformat").setup(opts)
		end,
		opts = {
			-- gofmt/indent behaviour that does not clobber what conform did
			indent_tables = true,
			indent = true,
			trim = { "whitespace", "ensure_final_newline" },
		},
	},
}