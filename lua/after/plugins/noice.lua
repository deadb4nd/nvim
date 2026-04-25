return {
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
            {
                "rcarriga/nvim-notify",
                opts = {
                    timeout           = 3000,
                    render            = "wrapped-compact",
                    stages            = "static",  -- no animations — snappy feel
                    background_colour = "#1a1b26", -- tokyonight-night base
                    max_height        = function() return math.floor(vim.o.lines * 0.75) end,
                    max_width         = function() return math.floor(vim.o.columns * 0.4) end,
                    icons             = {
                        ERROR = " ",
                        WARN  = " ",
                        INFO  = " ",
                        DEBUG = " ",
                        TRACE = " ",
                    },
                },
            },
        },
        opts = {
            cmdline   = {
                enabled = true,
                view    = "cmdline_popup",
                format  = {
                    cmdline     = { pattern = "^:", icon = "", lang = "vim" },
                    search_down = { kind = "search", icon = " ", lang = "regex" },
                    search_up   = { kind = "search", icon = " ", lang = "regex" },
                    filter      = { pattern = "^:%s*!", icon = "$", lang = "bash" },
                    lua         = { pattern = { "^:%s*lua%s+", "^:%s*lua%s*=%s*", "^:%s*=%s*" }, icon = "", lang = "lua" },
                    help        = { pattern = "^:%s*he?l?p?%s+", icon = "󰋗" },
                },
            },
            messages  = { enabled = true },
            popupmenu = { enabled = true, backend = "nui" },
            lsp       = {
                -- don't replace the custom handlers already set in display-settings.lua / cmp.lua
                hover     = { enabled = false },
                signature = { enabled = false },
                override  = {
                    ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                    ["vim.lsp.util.stylize_markdown"]                = true,
                    ["cmp.entry.get_documentation"]                  = true,
                },
            },
            presets   = {
                bottom_search         = false, -- floating cmdline for search too
                command_palette       = true,  -- popup at top-center — the main visual upgrade
                long_message_to_split = true,
                inc_rename            = false,
                lsp_doc_border        = true,
            },
            -- ── Suppress noisy messages ───────────────────────────────
            routes    = {
                { filter = { event = "msg_show", find = "%d+L, %d+B" },               opts = { skip = true } },
                { filter = { event = "msg_show", find = "; after #%d+" },             opts = { skip = true } },
                { filter = { event = "msg_show", find = "; before #%d+" },            opts = { skip = true } },
                { filter = { event = "msg_show", find = "%d fewer lines" },           opts = { skip = true } },
                { filter = { event = "msg_show", find = "%d more lines" },            opts = { skip = true } },
                { filter = { event = "msg_show", find = "already at newest change" }, opts = { skip = true } },
                { filter = { event = "msg_show", find = "already at oldest change" }, opts = { skip = true } },
                { filter = { event = "notify", find = "No information available" },   opts = { skip = true } },
                { filter = { event = "notify", find = "ready" },                      opts = { skip = true } },
                { filter = { event = "lsp", kind = "progress" },                      opts = { skip = true } },
            },
        },
        keys = {
            { "<leader>nd", function() require("noice").cmd("dismiss") end, desc = "Dismiss Notifications" },
            { "<leader>nh", function() require("noice").cmd("history") end, desc = "Notification History" },
        },
    },
}
