return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		opts = {
			notify_on_error = false,
			formatters_by_ft = {
				cpp = { "clang_format" },
				c = { "clang_format" },
				go = { "gofumpt", "goimports" },
				python = { "isort", "ruff" },
				lua = { "stylua" },
				ocaml = { "ocamlformat" },
				htmldjango = { "djlint" },
				css = { "prettier" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
				javascriptreact = { "prettier" },
				json = { "prettier" },
				jsonc = { "prettier" },
				html = { "prettier" },
				scss = { "prettier" },
				less = { "prettier" },
				markdown = { "prettier" },
				yaml = { "prettier" },
			},
			formatters = {
				clang_format = {
					prepend_args = {
						"--style={BasedOnStyle: llvm, IndentWidth: 4, TabWidth: 4, UseTab: Never}",
					},
				},
			},
			format_on_save = function(bufnr)
				local no_lsp_fallback = { c = true, cpp = true }
				return {
					timeout_ms = 2000,
					lsp_fallback = not no_lsp_fallback[vim.bo[bufnr].filetype],
				}
			end,
		},
	},
}