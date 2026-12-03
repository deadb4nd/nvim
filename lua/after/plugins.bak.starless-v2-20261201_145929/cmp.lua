return {
	-- ══════════════════════════════════════════════════════════════════════
	--  DRESSING — input / select popups
	-- ══════════════════════════════════════════════════════════════════════
	{
		"stevearc/dressing.nvim",
		event = "VeryLazy",
		opts = function()
			return {
				input = {
					enabled = true,
					default_prompt = "  ",
					title_pos = "center",
					border = "rounded",
					relative = "cursor",
					prefer_width = 50,
					max_width = { 140, 0.9 },
					min_width = { 20, 0.2 },
					win_options = {
						winblend = 0,
					},
					mappings = {
						n = { ["<Esc>"] = "Close", ["<CR>"] = "Confirm" },
						i = {
							["<C-c>"] = "Close",
							["<CR>"] = "Confirm",
							["<Up>"] = "HistoryPrev",
							["<Down>"] = "HistoryNext",
						},
					},
				},
				select = {
					enabled = true,
					backend = { "telescope", "builtin" },
					builtin = {
						border = "rounded",
						relative = "editor",
						win_options = {
							winblend = 0,
						},
					},
					telescope = require("telescope.themes").get_dropdown({
						borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
						layout_config = { width = 0.55, height = 0.45 },
					}),
				},
			}
		end,
	},

	-- ══════════════════════════════════════════════════════════════════════
	--  NVIM-CMP — completion
	-- ══════════════════════════════════════════════════════════════════════
	{
		"hrsh7th/nvim-cmp",
		event = { "InsertEnter", "CmdlineEnter" },
		dependencies = {
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-cmdline",
			"hrsh7th/cmp-nvim-lsp-signature-help",
			"windwp/nvim-autopairs",
			"rafamadriz/friendly-snippets",
			"onsails/lspkind.nvim",
		},
		config = function()
			local cmp = require("cmp")
			local types = require("cmp.types")
			local luasnip = require("luasnip")
			local lspkind = require("lspkind")

			require("luasnip.loaders.from_vscode").lazy_load()

			-- ── Snippets ──────────────────────────────────────────────────
			local ls = require("luasnip")
			local _s = ls.snippet
			local t = ls.text_node
			local i = ls.insert_node
			local f = ls.function_node
			local c = ls.choice_node
			local fmt = require("luasnip.extras.fmt").fmt
			local rep = require("luasnip.extras").rep

			-- Python
			ls.add_snippets("python", {
				_s("main", fmt('if __name__ == "__main__":\n    {}', { i(0) })),
				_s(
					"dc",
					fmt(
						"from dataclasses import dataclass\n@dataclass\nclass {}:\n    {}: {}\n    {}",
						{ i(1, "ClassName"), i(2, "field"), i(3, "str"), i(0) }
					)
				),
				_s(
					"class",
					fmt(
						'class {}:\n    "{}"\n    def __init__(self{}):\n        {}\n        {}',
						{ i(1, "ClassName"), i(2, "Class description"), i(3), i(4), i(0) }
					)
				),
				_s(
					"def",
					fmt(
						'def {}({}):\n    "{}\n    Args:\n        {}\n    Returns:\n        {}\n    "\n    {}',
						{ i(1, "function_name"), i(2), i(3, "Description"), i(4), i(5), i(0) }
					)
				),
				_s(
					"adef",
					fmt('async def {}({}):\n    "{}"\n    {}', { i(1, "async_func"), i(2), i(3, "Description"), i(0) })
				),
				_s("try", fmt("try:\n    {}\nexcept {} as e:\n    {}", { i(1), i(2, "Exception"), i(0) })),
				_s("with", fmt("with {}({}) as {}:\n    {}", { i(1, "open"), i(2, '"file.txt"'), i(3, "f"), i(0) })),
				_s("lc", fmt("[{} for {} in {}]", { i(1, "x"), i(2, "x"), i(3, "items") })),
				_s(
					"prop",
					fmt(
						'@property\ndef {}(self):\n    "{}"\n    return self._{}\n@{}.setter\ndef {}(self, value):\n    self._{} = value',
						{ i(1, "name"), i(2, "Description"), rep(1), rep(1), rep(1), rep(1) }
					)
				),
				_s(
					"route",
					fmt('@app.{}("{}")\nasync def {}({}):\n    "{}"\n    {}', {
						c(1, { t("get"), t("post"), t("put"), t("delete") }),
						i(2, "/endpoint"),
						i(3, "handler"),
						i(4),
						i(5, "Description"),
						i(0),
					})
				),
				_s(
					"fixture",
					fmt(
						'@pytest.fixture\ndef {}():\n    "{}"\n    {}\n    yield {}\n    {}',
						{ i(1, "fixture_name"), i(2, "Description"), i(3), i(4), i(0) }
					)
				),
				_s(
					"tdef",
					fmt(
						'def {}({}) -> {}:\n    "{}"\n    {}',
						{ i(1, "func"), i(2), i(3, "None"), i(4, "Description"), i(0) }
					)
				),
				_s(
					"log",
					fmt(
						"import logging\nlogger = logging.getLogger(__name__)\nlogger.setLevel(logging.{})",
						{ c(1, { t("INFO"), t("DEBUG"), t("WARNING"), t("ERROR") }) }
					)
				),
			})

			-- Go
			ls.add_snippets("go", {
				_s("main", fmt("func main() {{\n\t{}\n}}", { i(0) })),
				_s("fn", fmt("func {}({}) {} {{\n\t{}\n}}", { i(1, "name"), i(2), i(3, "error"), i(0) })),
				_s(
					"meth",
					fmt(
						"func ({} *{}) {}({}) {} {{\n\t{}\n}}",
						{ i(1, "s"), i(2, "Struct"), i(3, "Method"), i(4), i(5, "error"), i(0) }
					)
				),
				_s(
					"iface",
					fmt("type {} interface {{\n\t{}({}) {}\n}}", { i(1, "Interface"), i(2, "Method"), i(3), i(4) })
				),
				_s("struct", fmt("type {} struct {{\n\t{} {}\n}}", { i(1, "Struct"), i(2, "Field"), i(3, "string") })),
				_s(
					"iferr",
					fmt("if err != nil {{\n\t{}\n}}", {
						c(1, {
							fmt("return {}", { i(1, "err") }),
							t("log.Fatal(err)"),
							t("return nil, err"),
							t("panic(err)"),
						}),
					})
				),
				_s(
					"handler",
					fmt("func {}(w http.ResponseWriter, r *http.Request) {{\n\t{}\n}}", { i(1, "handler"), i(0) })
				),
				_s("go", fmt("go func() {{\n\t{}\n}}()", { i(0) })),
				_s(
					"sel",
					fmt(
						"select {{\ncase {}<-{}:\n\t{}\ncase <-time.After({}):\n\t{}\n}}",
						{ i(1, "v"), i(2, "ch"), i(3), i(4, "time.Second"), i(0) }
					)
				),
				_s("forr", fmt("for {}, {} := range {} {{\n\t{}\n}}", { i(1, "i"), i(2, "v"), i(3, "slice"), i(0) })),
				_s(
					"test",
					fmt(
						'func Test{}(t *testing.T) {{\n\ttests := []struct {{\n\t\tname string\n\t\t{}\n\t}}{{\n\t\t{{\n\t\t\tname: "{}",\n\t\t\t{},\n\t\t}},\n\t}}\n\tfor _, tt := range tests {{\n\t\tt.Run(tt.name, func(t *testing.T) {{\n\t\t\t{}\n\t\t}})\n\t}}\n}}',
						{ i(1, "Function"), i(2), i(3, "test case"), i(4), i(0) }
					)
				),
				_s(
					"defer",
					fmt(
						"defer func() {{\n\tif err := {}; err != nil {{\n\t\t{}\n\t}}\n}}()",
						{ i(1, "cleanup()"), i(0) }
					)
				),
				_s(
					"ctx",
					fmt(
						"ctx, cancel := context.WithTimeout(context.Background(), {})\ndefer cancel()",
						{ i(1, "5*time.Second") }
					)
				),
			})

			-- Rust
			ls.add_snippets("rust", {
				_s("main", fmt("fn main() {{\n    {}\n}}", { i(0) })),
				_s("fn", fmt("fn {}({}) -> {} {{\n    {}\n}}", { i(1, "name"), i(2), i(3, "()"), i(0) })),
				_s("pfn", fmt("pub fn {}({}) -> {} {{\n    {}\n}}", { i(1, "name"), i(2), i(3, "()"), i(0) })),
				_s("struct", fmt("struct {} {{\n    {}: {},\n}}", { i(1, "Name"), i(2, "field"), i(3, "String") })),
				_s("enum", fmt("enum {} {{\n    {},\n}}", { i(1, "Name"), i(2, "Variant") })),
				_s("impl", fmt("impl {} {{\n    {}\n}}", { i(1, "Type"), i(0) })),
				_s(
					"trait",
					fmt(
						"trait {} {{\n    fn {}(&self{}) -> {};\n}}",
						{ i(1, "Trait"), i(2, "method"), i(3), i(4, "()") }
					)
				),
				_s(
					"match",
					fmt("match {} {{\n    {} => {{}},\n    _ => {{}},\n}}", { i(1, "value"), i(2, "pattern") })
				),
				_s("ifl", fmt("if let {} = {} {{\n    {}\n}}", { i(1, "Some(x)"), i(2, "value"), i(0) })),
				_s(
					"res",
					fmt(
						"match {} {{\n    Ok({}) => {{}},\n    Err({}) => {{}},\n}}",
						{ i(1, "result"), i(2, "val"), i(3, "err") }
					)
				),
				_s("test", fmt("#[test]\nfn {}() {{\n    {}\n}}", { i(1, "test_name"), i(0) })),
				_s("mod", fmt("mod {} {{\n    {}\n}}", { i(1, "module"), i(0) })),
				_s(
					"derive",
					fmt("#[derive({})]", {
						c(1, {
							t("Debug, Clone"),
							t("Debug, Clone, PartialEq"),
							t("Debug, Clone, Serialize, Deserialize"),
							t("Debug, Clone, Copy"),
						}),
					})
				),
				_s(
					"afn",
					fmt("async fn {}({}) -> {} {{\n    {}\n}}", { i(1, "name"), i(2), i(3, "Result<()>"), i(0) })
				),
				_s("spawn", fmt("tokio::spawn(async move {{\n    {}\n}});", { i(0) })),
				_s(
					"macro",
					fmt(
						"macro_rules! {} {{\n    ({}) => {{\n        {}\n    }};\n}}",
						{ i(1, "macro_name"), i(2, "$var:expr"), i(0) }
					)
				),
			})

			-- C
			ls.add_snippets("c", {
				_s("main", fmt("int main(int argc, char *argv[]) {{\n    {}\n    return 0;\n}}", { i(0) })),
				_s("fn", fmt("{} {}({}) {{\n    {}\n}}", { i(1, "void"), i(2, "function"), i(3), i(0) })),
				_s("sfn", fmt("static {} {}({}) {{\n    {}\n}}", { i(1, "void"), i(2, "function"), i(3), i(0) })),
				_s("struct", fmt("typedef struct {{\n    {};\n}} {};", { i(1, "int field"), i(2, "struct_name") })),
				_s(
					"guard",
					fmt("#ifndef {}_H\n#define {}_H\n{}\n#endif // {}_H", {
						f(function(args)
							return args[1][1]:upper()
						end, { 1 }),
						f(function(args)
							return args[1][1]:upper()
						end, { 1 }),
						i(0),
						f(function(args)
							return args[1][1]:upper()
						end, { 1 }),
					})
				),
				_s(
					"for",
					fmt(
						"for (int {} = 0; {} < {}; {}++) {{\n    {}\n}}",
						{ i(1, "i"), rep(1), i(2, "n"), rep(1), i(0) }
					)
				),
				_s("while", fmt("while ({}) {{\n    {}\n}}", { i(1, "condition"), i(0) })),
				_s(
					"switch",
					fmt(
						"switch ({}) {{\n    case {}:\n        {}\n        break;\n    default:\n        {}\n        break;\n}}",
						{ i(1, "var"), i(2, "value"), i(3), i(0) }
					)
				),
				_s(
					"malloc",
					fmt(
						"{} *{} = ({} *)malloc(sizeof({}) * {});\nif ({} == NULL) {{\n    {}\n}}",
						{ i(1, "type"), i(2, "ptr"), rep(1), rep(1), i(3, "n"), rep(2), i(0, "return NULL;") }
					)
				),
				_s(
					"fopen",
					fmt('FILE *{} = fopen("{}", "{}");\nif ({} == NULL) {{\n    {}\n}}', {
						i(1, "fp"),
						i(2, "filename"),
						c(3, { t("r"), t("w"), t("a"), t("rb"), t("wb") }),
						rep(1),
						i(0, "return 1;"),
					})
				),
				_s("debug", fmt('printf("DEBUG [%s:%d]: {}\\n", __FILE__, __LINE__{});', { i(1, "%s"), i(2) })),
				_s("enum", fmt("typedef enum {{\n    {},\n}} {};", { i(1, "VALUE1"), i(2, "enum_name") })),
			})

			-- ── Autopairs ─────────────────────────────────────────────────
			require("nvim-autopairs").setup({
				check_ts = true,
				ts_config = {
					lua = { "string", "source" },
					javascript = { "string", "template_string" },
				},
				fast_wrap = {
					map = "<M-e>",
					chars = { "{", "[", "(", '"', "'" },
					pattern = [=[[%'%"%>%]%)%}%,]]=],
					end_key = "$",
					keys = "qwertyuiopzxcvbnmasdfghjkl",
					check_comma = true,
					highlight = "Search",
					highlight_grey = "Comment",
				},
			})

			local function set_cmp_hl()
				vim.api.nvim_set_hl(0, "CmpPmenu", { link = "NormalFloat" })
				vim.api.nvim_set_hl(0, "CmpPmenuBorder", { link = "FloatBorder" })
				vim.api.nvim_set_hl(0, "CmpSel", { link = "PmenuSel" })
				vim.api.nvim_set_hl(0, "CmpSelBorder", { link = "FloatBorder" })
				vim.api.nvim_set_hl(0, "CmpBorder", { link = "FloatBorder" })
				vim.api.nvim_set_hl(0, "CmpDoc", { link = "NormalFloat" })
				vim.api.nvim_set_hl(0, "CmpDocBorder", { link = "FloatBorder" })
				vim.api.nvim_set_hl(0, "CmpItemAbbr", { fg = "#EAF0FA" })
				vim.api.nvim_set_hl(0, "CmpItemAbbrMatch", { fg = "#64B5FF", bold = false })
				vim.api.nvim_set_hl(0, "CmpItemAbbrMatchFuzzy", { fg = "#64B5FF", bold = false })
				vim.api.nvim_set_hl(0, "CmpItemMenu", { fg = "#6C7A92" })

				local kind_colors = {
					-- Starless: cobalt=keywords, amber=functions, ice=types,
					-- sage=strings, lavender=constants, rose=special
					Text = "#B8C4D6",
					Method = "#F5C46F",
					Function = "#F5C46F",
					Constructor = "#79D7E3",
					Field = "#8FBCE6",
					Variable = "#EAF0FA",
					Class = "#79D7E3",
					Interface = "#79D7E3",
					Module = "#79D7E3",
					Property = "#8FBCE6",
					Unit = "#C7A6FF",
					Value = "#C7A6FF",
					Enum = "#79D7E3",
					Keyword = "#64B5FF",
					Snippet = "#97D4A6",
					Color = "#C7A6FF",
					File = "#B8C4D6",
					Reference = "#F5C46F",
					Folder = "#B8C4D6",
					EnumMember = "#C7A6FF",
					Constant = "#C7A6FF",
					Struct = "#79D7E3",
					Event = "#EBCB8B",
					Operator = "#B8C4D6",
					TypeParameter = "#79D7E3",
				}
				for kind, color in pairs(kind_colors) do
					vim.api.nvim_set_hl(0, "CmpItemKind" .. kind, { fg = color })
				end
			end
			set_cmp_hl()
			vim.api.nvim_create_autocmd("ColorScheme", { pattern = "*", callback = set_cmp_hl })

			-- ── CMP setup ─────────────────────────────────────────────────
			cmp.setup({
				completion = { completeopt = "menu,menuone,noinsert" },
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				window = {
					completion = {
						border = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" },
						scrollbar = true,
						col_offset = -3,
						side_padding = 1,
						winhighlight = "Normal:CmpPmenu,FloatBorder:CmpPmenuBorder,CursorLine:CmpSel,Search:None",
						win_options = { winblend = 0 },
					},
					documentation = {
						border = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" },
						max_width = 80,
						max_height = 20,
						scrollbar = true,
						winhighlight = "Normal:CmpDoc,FloatBorder:CmpDocBorder",
						win_options = { winblend = 0 },
					},
				},
				formatting = {
					fields = { "kind", "abbr", "menu" },
					format = lspkind.cmp_format({
						mode = "symbol_text",
						maxwidth = { abbr = 44, menu = 16 },
						ellipsis_char = "…",
						menu = {
							nvim_lsp = " lsp",
							nvim_lsp_signature_help = " sig",
							luasnip = "󰃐 snip",
							buffer = "󰈙 buf",
							path = " path",
							cmdline = " cmd",
						},
						before = function(_, item)
							local detail = item.detail
							if detail and detail ~= "" then
								detail = vim.fn.strcharpart(detail, 0, 22)
								item.abbr = item.abbr .. "  " .. detail
								item.detail = nil
							end
							return item
						end,
					}),
				},
				mapping = cmp.mapping.preset.insert({
					["<C-n>"] = cmp.mapping.select_next_item(),
					["<C-p>"] = cmp.mapping.select_prev_item(),
					["<C-b>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-Space>"] = cmp.mapping.complete(),
					["<C-e>"] = cmp.mapping.abort(),
					["<C-y>"] = cmp.mapping.confirm({ select = true }),
				}),
				sources = cmp.config.sources({
					{ name = "nvim_lsp",                priority = 1000 },
					{ name = "luasnip",                 priority = 750 },
					{ name = "nvim_lsp_signature_help", priority = 500 },
					{ name = "path",                    priority = 250 },
					{ name = "buffer",                  priority = 250, keyword_length = 3 },
				}),
				experimental = {
					ghost_text = { hl_group = "Comment" },
				},
			})

			-- ── Cmdline completion (/, :, :search) ─────────────────────────
			cmp.setup.cmdline("/", {
				mapping = cmp.mapping.preset.cmdline(),
				sources = cmp.config.sources({ { name = "buffer" } }),
			})
			cmp.setup.cmdline(":", {
				mapping = cmp.mapping.preset.cmdline(),
				sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
			})

			local cmp_autopairs = require("nvim-autopairs.completion.cmp")
			cmp.event:on("confirm_done", function(event)
				local item = event.entry:get_completion_item()
				local k = item and item.kind
				if k == types.lsp.CompletionItemKind.Function or k == types.lsp.CompletionItemKind.Method then
					cmp_autopairs.on_confirm_done()(event)
					vim.schedule(function()
						if vim.api.nvim_get_mode().mode:match("[is]") then
							cmp.complete({ reason = cmp.ContextReason.Auto })
						end
					end)
				end
			end)
		end,
	},

	-- ══════════════════════════════════════════════════════════════════════
	--  LSP CORE
	-- ══════════════════════════════════════════════════════════════════════
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile", "VeryLazy" },
		dependencies = {
			{ "williamboman/mason.nvim", cmd = { "Mason", "MasonInstall", "MasonUpdate" } },
			"williamboman/mason-lspconfig.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim",
			{
				"j-hui/fidget.nvim",
				enabled = false,
				opts = { notification = { window = { winblend = 0 } } },
			},
			"hrsh7th/cmp-nvim-lsp",
			"nvim-telescope/telescope.nvim",
		},
		config = function()
			-- ── Diagnostic config ─────────────────────────────────────────
			vim.diagnostic.config({
				virtual_text = {
					prefix = "●",
					spacing = 4,
					severity = { min = vim.diagnostic.severity.HINT },
					format = function(d)
						local msg = d.message:gsub("%s+", " ")
						if #msg > 120 then
							msg = msg:sub(1, 119) .. "…"
						end
						return msg
					end,
				},
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = " ",
						[vim.diagnostic.severity.WARN] = " ",
						[vim.diagnostic.severity.HINT] = " ",
						[vim.diagnostic.severity.INFO] = " ",
					},
				},
				underline = true,
				update_in_insert = false,
				severity_sort = true,
				float = {
					border = "rounded",
					source = "if_many",
					header = "",
					prefix = function(d)
						local icons = { ERROR = " ", WARN = " ", INFO = " ", HINT = " " }
						local level = vim.diagnostic.severity[d.severity]
						return icons[level] .. " ", "Diagnostic" .. level:gsub("^%l", string.upper)
					end,
					focusable = true,
					style = "minimal",
					max_width = 100,
					max_height = 30,
				},
			})

			-- ── Hover handler ─────────────────────────────────────────────
			require("lspconfig.ui.windows").default_options.border = "rounded"
			vim.lsp.handlers["textDocument/hover"] = function(err, result, ctx, config)
				return vim.lsp.handlers.hover(
					err,
					result,
					ctx,
					vim.tbl_deep_extend("force", config or {}, {
						border = "rounded",
						max_width = 100,
						max_height = 30,
						title = "  󰋼 Documentation ",
					})
				)
			end
			-- ── Signature handler ─────────────────────────────────────────
			vim.lsp.handlers["textDocument/signatureHelp"] = function(err, result, ctx, config)
				return vim.lsp.handlers.signature_help(
					err,
					result,
					ctx,
					vim.tbl_deep_extend("force", config or {}, {
						border = "rounded",
						focusable = false,
						relative = "cursor",
						title = "  󰊕 Signature ",
					})
				)
			end
			-- ── LspAttach ─────────────────────────────────────────────────
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
				callback = function(event)
					local map = function(keys, func, desc)
						vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
					end
					local tb = require("telescope.builtin")

					map("gd", tb.lsp_definitions, "[G]oto [D]efinition")
					map("gr", tb.lsp_references, "[G]oto [R]eferences")
					map("gI", tb.lsp_implementations, "[G]oto [I]mplementation")
					map("<leader>D", tb.lsp_type_definitions, "Type [D]efinition")
					map("<leader>ds", tb.lsp_document_symbols, "[D]ocument [S]ymbols")
					map("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")
					map("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction")
					map("K", vim.lsp.buf.hover, "Hover Documentation")
					map("<leader>hr", vim.lsp.buf.hover, "Hover Documentation")
					map("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
					map("<leader>q", function()
						tb.diagnostics({ bufnr = 0 })
					end, "Buffer Diagnostics")
					map("<leader>Q", tb.diagnostics, "Workspace Diagnostics")
					map("]d", vim.diagnostic.goto_next, "Next [D]iagnostic")
					map("[d", vim.diagnostic.goto_prev, "Previous [D]iagnostic")

					map("<leader>df", vim.diagnostic.open_float, "Diagnostic Float")
					map("<leader>cl", vim.lsp.codelens.run, "[C]ode [L]ens run")
					map("<leader>oi", function()
						vim.lsp.buf.code_action({
							context = { only = { "source.organizeImports" }, diagnostics = {} },
							apply = true,
						})
					end, "Organize Imports")

					local client = vim.lsp.get_clients({ id = event.data.client_id })[1]
					if client then
						if client.server_capabilities.inlayHintProvider and client.name ~= "ruff" then
							vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
						end
						if client.server_capabilities.codeLensProvider then
							vim.lsp.codelens.enable(true, { bufnr = event.buf })
						end
						if client.server_capabilities.documentHighlightProvider then
							local augrp = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
							vim.api.nvim_create_autocmd(
								{ "CursorHold", "CursorHoldI" },
								{ buffer = event.buf, group = augrp, callback = vim.lsp.buf.document_highlight }
							)
							vim.api.nvim_create_autocmd(
								{ "CursorMoved", "CursorMovedI" },
								{ buffer = event.buf, group = augrp, callback = vim.lsp.buf.clear_references }
							)
						end
					end
				end,
			})

			-- ── Capabilities ──────────────────────────────────────────────
			local capabilities = vim.tbl_deep_extend(
				"force",
				vim.lsp.protocol.make_client_capabilities(),
				require("cmp_nvim_lsp").default_capabilities()
			)

			-- ── Servers ───────────────────────────────────────────────────
			local servers = {
				bashls = {
					filetypes = { "bash", "sh", "zsh" },
					settings = {
						bashIde = { highlightParsingErrors = true, addSemicolons = true },
					},
				},
				kotlin_language_server = {
					filetypes = { "kotlin" },
					root_dir = require("lspconfig.util").root_pattern(
						"settings.gradle.kts",
						"build.gradle.kts",
						".git"
					),
				},
				-- ocamllsp = {
				-- 	filetypes = { "ocaml", "reason" },
				-- 	-- nvim 0.12: as a function, `cmd` must return an RPC client,
				-- 	-- NOT an argv list. Resolve the binary up-front instead.
				-- 	cmd = (function()
				-- 		if vim.fn.executable("ocamllsp") == 1 then
				-- 			return { "ocamllsp" }
				-- 		end
				-- 		local opam_lsp = vim.fn.expand("~/.opam/default/bin/ocamllsp")
				-- 		if vim.fn.executable(opam_lsp) == 1 then
				-- 			return { opam_lsp }
				-- 		end
				-- 		return {}
				-- 	end)(),
				-- 	-- ocamllsp spawns `ocamlformat-rpc`/`ocamlformat` (for hover types)
				-- 	-- from ITS env. Ensure the opam switch bin is on the server PATH
				-- 	-- even when nvim was launched without the opam env sourced.
				-- 	cmd_env = {
				-- 		PATH = (function()
				-- 			local opam_bin = vim.fn.expand("~/.opam/default/bin")
				-- 			local cur = vim.env.PATH or ""
				-- 			if vim.fn.glob(opam_bin .. "/ocamlformat-rpc") ~= "" and not cur:find(opam_bin, 1, true) then
				-- 				return opam_bin .. ":" .. cur
				-- 			end
				-- 			return cur
				-- 		end)(),
				-- 	},
				-- 	settings = {
				-- 		codelens = { enable = true },
				-- 		inlayHints = { enable = true },
				-- 		extendedHover = { enable = true },
				-- 		duneDiagnostics = { enable = true },
				-- 		syntaxDocumentation = { enable = true },
				-- 	},
				-- 	on_attach = function(client, bufnr)
				-- 		if client.server_capabilities.inlayHintProvider then
				-- 			vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
				-- 		end
				-- 	end,
				-- },
				gopls = {
					settings = {
						gopls = {
							gofumpt = true,
							codelenses = {
								gc_details = false,
								generate = true,
								regenerate_cgo = true,
								run_govulncheck = true,
								test = true,
								tidy = true,
								upgrade_dependency = true,
								vendor = true,
							},
							hints = {
								assignVariableTypes = true,
								compositeLiteralFields = true,
								compositeLiteralTypes = true,
								constantValues = true,
								functionTypeParameters = true,
								parameterNames = true,
								rangeVariableTypes = true,
							},
							analyses = {
								fieldalignment = true,
								nilness = true,
								unusedparams = true,
								unusedwrite = true,
								useany = true,
							},
							usePlaceholders = true,
							completeUnimported = true,
							staticcheck = true,
							directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
							semanticTokens = true,
						},
					},
				},
				rust_analyzer = {
					settings = {
						["rust-analyzer"] = {
							cargo = { allFeatures = true, loadOutDirsFromCheck = true, runBuildScripts = true },
							check = {
								allTargets = true,
								overrideCommand = { "cargo", "clippy", "--all-targets", "--message-format=json" },
							},
							procMacro = {
								enable = true,
								ignored = {
									["async-trait"] = { "async_trait" },
									["napi-derive"] = { "napi" },
									["async-recursion"] = { "async_recursion" },
								},
							},
						},
					},
				},
				pyright = {
					settings = {
						python = {
							analysis = {
								autoSearchPaths = true,
								diagnosticMode = "workspace",
								useLibraryCodeForTypes = true,
								typeCheckingMode = "basic",
								inlayHints = {
									parameterNames = { enabled = "all" },
									variableTypes = { enabled = true },
									functionReturnTypes = { enabled = true },
									genericTypes = { enabled = true },
								},
							},
						},
					},
				},
				ruff = {
					filetypes = { "python" },
					settings = {
						ruff = {
							lineLength = 100,
							lint = {
								select = {
									"E", "F", "W", "I", "B", "UP", "C4",
								},
								ignore = { "E501" }, -- line length is a formatter concern
							},
							format = { quoteStyle = "double" },
						},
					},
					-- ruff only does diagnostics + code actions; pyright is the typist.
					on_attach = function(client, bufnr)
						-- disable ruff's inlay hints (pyright does those better)
						if client.server_capabilities.inlayHintProvider then
							vim.lsp.inlay_hint.enable(false, { bufnr = bufnr })
						end
					end,
				},
				clangd = {
					cmd = {
						"clangd",
						"--background-index",
						"--clang-tidy",
						"--header-insertion=iwyu",
						"--completion-style=detailed",
						"--function-arg-placeholders=true",
						"--fallback-style=llvm",
						"--query-driver=/home/itz_4ura/.platformio/packages/toolchain-*/bin/*,/usr/lib/llvm-*/bin/*",
						"--all-scopes-completion", -- complete symbols not yet imported/visible
						"--pch-storage=memory", -- faster, avoids disk churn (uses more RAM)
						"--header-insertion-decorators", -- shows • next to auto-inserted headers
						"-j=4",        -- parallel indexing workers, tune to your cores
					},
					init_options = {
						usePlaceholders = true,
						completeUnimported = true,
						clangdFileStatus = true,
						semanticHighlighting = true,
					},
					capabilities = {
						textDocument = {
							completion = {
								editsNearCursor = true,
							},
						},
						offsetEncoding = { "utf-16" },
					},
				},
				lua_ls = {
					settings = {
						Lua = {
							runtime = { version = "LuaJIT" },
							workspace = {
								checkThirdParty = false,
								library = { "${3rd}/luv/library", unpack(vim.api.nvim_get_runtime_file("", true)) },
							},
							completion = { callSnippet = "Replace" },
							telemetry = { enable = false },
							diagnostics = { globals = { "vim" } },
							hint = { enable = true, arrayIndex = "Disable", await = true, paramName = "Literal", paramType = true },
						},
					},
				},
				-- ══ Web dev (TS/JS, React, Tailwind, CSS, HTML, JSON) ─────────
				vtsls = {
					settings = {
						vtsls = {
							autoUseWorkspaceTsdk = true,
						},
						typescript = {
							inlayHints = {
								parameterNames = { enabled = "all" },
								parameterTypes = { enabled = true },
								variableTypes = { enabled = true },
								propertyDeclarationTypes = { enabled = true },
								functionLikeReturnTypes = { enabled = true },
								enumMemberValues = { enabled = true },
							},
							tsserver = {
								-- cap memory: avoids GC stalls on big repos
								maxTsServerMemory = 8192,
								-- whole-project type-checking ON: catches cross-file
								-- errors live across the codebase (costs some CPU)
								enableProjectDiagnostics = true,
							},
							suggest = {
								-- auto-imports on every keystroke are the #2 lag source
								-- on large codebases; keep insertText faster feedback
								includeCompletionsForModuleExports = false,
								includeCompletionsWithInsertText = true,
								completeFunctionCalls = false,
							},
						},
						javascript = {
							inlayHints = {
								parameterNames = { enabled = "all" },
								parameterTypes = { enabled = true },
								variableTypes = { enabled = true },
								propertyDeclarationTypes = { enabled = true },
								functionLikeReturnTypes = { enabled = true },
								enumMemberValues = { enabled = true },
							},
							tsserver = {
								maxTsServerMemory = 8192,
								enableProjectDiagnostics = true,
							},
							suggest = {
								includeCompletionsForModuleExports = false,
								includeCompletionsWithInsertText = true,
								completeFunctionCalls = false,
							},
						},
					},
				},
				tailwindcss = {
					settings = {
						tailwindCSS = {
							experimental = { classRegex = true },
							validate = true,
						},
					},
				},
				cssls = {},
				html = {},
				jsonls = {},
				eslint = {
					settings = {
						format = false, -- prettier owns formatting
						workingDirectories = { mode = "auto" },
					},
				},
				emmet_ls = {},
			}

			vim.lsp.enable("kotlin_language_server")

			-- ── Mason ─────────────────────────────────────────────────────
			require("mason").setup({
				ui = {
					border = "rounded",
					width = 0.8,
					height = 0.8,
					icons = {
						package_installed = "󰄬 ",
						package_pending = "󰔟 ",
						package_uninstalled = "󰅖 ",
					},
				},
			})

			local ensure_installed = vim.tbl_keys(servers)
			ensure_installed = vim.tbl_filter(function(s)
				-- ocamllsp ships via opam; bashls via npm (~/.local/bin)
				return s ~= "ocamllsp" and s ~= "bashls"
			end, ensure_installed)
			-- mason package names use dashes, lspconfig server names don't
			local mason_name = {
				kotlin_language_server = "kotlin-language-server",
				lua_ls = "lua-language-server",
				rust_analyzer = "rust-analyzer",
				tailwindcss = "tailwindcss-language-server",
				cssls = "css-lsp",
				html = "html-lsp",
				jsonls = "json-lsp",
				eslint = "eslint-lsp",
				emmet_ls = "emmet-ls",
			}
			ensure_installed = vim.tbl_map(function(s)
				return mason_name[s] or s
			end, ensure_installed)
			vim.list_extend(
				ensure_installed,
				{ "stylua", "clang-format", "gofumpt", "goimports", "ruff", "black", "prettier" }
			)
			require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

			require("mason-lspconfig").setup({ automatic_enable = false })
			for server_name, server_opts in pairs(servers) do
				-- Only register servers that actually exist on disk (ocamllsp lives in opam)
				local starts = true
				if type(server_opts.cmd) == "function" then
					local resolved = server_opts.cmd()
					starts = type(resolved) == "table" and #resolved > 0
				elseif type(server_opts.cmd) == "table" then
					starts = #server_opts.cmd > 0 and vim.fn.executable(server_opts.cmd[1]) == 1
				end
				if not starts then
					vim.notify(
						server_name .. ": binary not found, LSP disabled (install via opam/mason)",
						vim.log.levels.WARN
					)
				else
					local opts = vim.tbl_deep_extend("force", {}, server_opts)
					opts.capabilities = vim.tbl_deep_extend("force", {}, capabilities, opts.capabilities or {})
					vim.lsp.config(server_name, opts)
					vim.lsp.enable(server_name)
				end
			end
		end,
	},
}
