return {
    "brenoprata10/nvim-highlight-colors",
    event = "VeryLazy",
    config = function()
        require("nvim-highlight-colors").setup({
            render = "background",
            virtual_symbol = "⬤",
            virtual_symbol_prefix = "",
        })
        -- Follow the palette instead of a baked-in blue.
        local function apply()
            local c = vim.g.hearth or require("hearth").variants.night
            vim.api.nvim_set_hl(0, "HighlightColorsVirtual", { fg = c.accent, bg = "NONE", bold = true })
        end
        apply()
        vim.api.nvim_create_autocmd("ColorScheme", {
            group = vim.api.nvim_create_augroup("hearth-highlight-colors", { clear = true }),
            callback = apply,
        })
    end,
}
