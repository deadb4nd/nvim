-- Winbar breadcrumbs: shows current file path + symbol context (function/class/etc.)
-- Requires LSP with documentSymbolProvider (gopls, pyright, clangd, etc. all support it)
return {
    {
        "utilyre/barbecue.nvim",
        name         = "barbecue",
        version      = "*",
        event        = { "BufReadPost", "BufNewFile" },
        dependencies = {
            "SmiteshP/nvim-navic",
            "nvim-tree/nvim-web-devicons",
        },
        opts         = {
            attach_navic       = true, -- auto-attaches navic on LspAttach
            show_dirname       = false,
            show_basename      = true,
            show_modified      = true,
            modified_indicator = "●",
            symbols            = {
                separator = " › ",
                ellipsis  = "…",
                modified  = "●",
            },
            exclude_filetypes  = {
                "netrw", "toggleterm", "NvimTree",
                "Trouble", "lazy", "mason", "help",
            },
            -- Inherit from the active colorscheme for best integration
            theme              = "auto",
        },
    },
}
