return {

    {
        "stevearc/conform.nvim",
        event = "VeryLazy",
        opts = {
            notify_on_error = false,
            format_on_save = function(bufnr)
                local disable_filetypes = { c = true, cpp = true }
                return {
                    timeout_ms = 2000,
                    lsp_fallback = not disable_filetypes[vim.bo[bufnr].filetype],
                }
            end,
            formatters_by_ft = {
                python = { "isort", "black" },
            },
        },
    }
}
