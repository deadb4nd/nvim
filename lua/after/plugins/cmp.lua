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

return {
	-- ══════════════════════════════════════════════════════════════════════
	--  CONFORM
	-- ══════════════════════════════════════════════════════════════════════
	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		opts = {
			formatters_by_ft = {
				kotlin = { "ktfmt" },
				cpp = { "clang_format" },
				c = { "clang_format" },
				go = { "gofumpt", "goimports" },
				python = { "black", "ruff" },
				lua = { "stylua" },
				ocaml = { "ocamlformat" },
			},
			format_on_save = {
				timeout_ms = 500,
				lsp_fallback = true,
			},
		},
	},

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

			-- ── CMP highlights (tokyonight-flavored) ──────────────────────
			local function set_cmp_hl()
				-- Menu background
				vim.api.nvim_set_hl(0, "CmpPmenu", { bg = "#16161e" })
				vim.api.nvim_set_hl(0, "CmpPmenuBorder", { fg = "#3b4261", bg = "#16161e" })
				vim.api.nvim_set_hl(0, "CmpSel", { bg = "#292e42", bold = true })
				vim.api.nvim_set_hl(0, "CmpDoc", { bg = "#16161e" })
				vim.api.nvim_set_hl(0, "CmpDocBorder", { fg = "#3b4261", bg = "#16161e" })

				-- Kind icon colors — each kind gets its own color
				vim.api.nvim_set_hl(0, "CmpItemKindFunction", { fg = "#7aa2f7", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindMethod", { fg = "#7aa2f7", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindConstructor", { fg = "#7aa2f7", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindVariable", { fg = "#7dcfff", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindField", { fg = "#7dcfff", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindProperty", { fg = "#7dcfff", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindClass", { fg = "#e0af68", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindStruct", { fg = "#e0af68", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindInterface", { fg = "#e0af68", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindModule", { fg = "#e0af68", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindKeyword", { fg = "#bb9af7", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindEnum", { fg = "#bb9af7", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindEnumMember", { fg = "#bb9af7", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindConstant", { fg = "#ff9e64", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindValue", { fg = "#ff9e64", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindSnippet", { fg = "#9ece6a", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindText", { fg = "#565f89", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindFile", { fg = "#9ece6a", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindFolder", { fg = "#9ece6a", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindEvent", { fg = "#f7768e", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindOperator", { fg = "#f7768e", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindTypeParameter", { fg = "#1abc9c", bg = "NONE" })
				vim.api.nvim_set_hl(0, "CmpItemKindReference", { fg = "#1abc9c", bg = "NONE" })

				-- Abbreviation match highlighting
				vim.api.nvim_set_hl(0, "CmpItemAbbrMatch", { fg = "#7aa2f7", bold = true })
				vim.api.nvim_set_hl(0, "CmpItemAbbrMatchFuzzy", { fg = "#7dcfff", bold = true })
				vim.api.nvim_set_hl(0, "CmpItemAbbrDeprecated", { fg = "#565f89", strikethrough = true })
				vim.api.nvim_set_hl(0, "CmpItemMenu", { fg = "#565f89", italic = true })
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
					},
					documentation = {
						border = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" },
						max_width = 80,
						max_height = 20,
						scrollbar = true,
						winhighlight = "Normal:CmpDoc,FloatBorder:CmpDocBorder",
					},
				},
				formatting = {
					fields = { "kind", "abbr", "menu" },
					format = function(entry, vim_item)
						local kind_icons = {
							Text = "󰉿",
							Method = "󰆧",
							Function = "󰊕",
							Constructor = "",
							Field = "󰜢",
							Variable = "󰀫",
							Class = "󰠱",
							Interface = "",
							Module = "",
							Property = "󰜢",
							Unit = "󰑭",
							Value = "󰎠",
							Enum = "",
							Keyword = "󰌋",
							Snippet = "",
							Color = "󰏘",
							File = "󰈙",
							Reference = "󰈇",
							Folder = "󰉋",
							EnumMember = "",
							Constant = "󰏿",
							Struct = "󰙅",
							Event = "",
							Operator = "󰆕",
							TypeParameter = "󰊄",
						}
						local source_names = {
							nvim_lsp = " lsp",
							luasnip = "󰃐 snip",
							buffer = "󰈙 buf",
							path = " path",
							nvim_lsp_signature_help = "󰊕 sig",
						}
						vim_item.kind = string.format(" %s ", kind_icons[vim_item.kind] or "")
						vim_item.menu = source_names[entry.source.name] or entry.source.name
						local max = 45
						if #vim_item.abbr > max then
							vim_item.abbr = vim_item.abbr:sub(1, max) .. "…"
						end
						return vim_item
					end,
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
		event = "VeryLazy",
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
					severity = { min = vim.diagnostic.severity.WARN },
					format = function(d)
						return d.message .. " "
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

					local client = vim.lsp.get_clients({ id = event.data.client_id })[1]
					if client and client.server_capabilities.documentHighlightProvider then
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
				kotlin_language_server = {
					filetypes = { "kotlin" },
					root_dir = require("lspconfig.util").root_pattern(
						"settings.gradle.kts",
						"build.gradle.kts",
						".git"
					),
				},
				ocamllsp = {
					settings = {
						codelens = { enable = true },
						inlayHints = { enable = true },
						extendedHover = { enable = true },
						duneDiagnostics = { enable = true },
						syntaxDocumentation = { enable = true },
					},
					on_attach = function(client, bufnr)
						if client.server_capabilities.inlayHintProvider then
							vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
						end
					end,
				},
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
							checkOnSave = { allFeatures = true, command = "clippy", extraArgs = { "--no-deps" } },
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
							},
						},
					},
				},
				clangd = {
					cmd = {
						"clangd",
						"--background-index",
						"--clang-tidy",
						"--header-insertion=iwyu",
						"--completion-style=detailed",
						"--function-arg-placeholders",
						"--fallback-style=llvm",
					},
					init_options = { usePlaceholders = true, completeUnimported = true, clangdFileStatus = true },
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
						},
					},
				},
			}

			vim.lsp.config("kotlin_language_server", {
				cmd = { "/home/itz_4ura/.local/share/kotlin-language-server/server/bin/kotlin-language-server" },
				filetypes = { "kotlin" },
				root_dir = function(fname)
					local util = require("lspconfig.util")
					return util.root_pattern("settings.gradle.kts", "build.gradle.kts", ".git")(fname)
				end,
				capabilities = capabilities,
			})
			vim.lsp.enable("kotlin_language_server")
			-- setup ocamllsp directly — not through mason
			local ocaml_config = servers["ocamllsp"] or {}
			ocaml_config.capabilities = vim.tbl_deep_extend("force", {}, capabilities, ocaml_config.capabilities or {})
			vim.lsp.config = vim.lsp.config or {}
			vim.lsp.config("ocamllsp", ocaml_config)
			vim.lsp.enable("ocamllsp")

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
				return s ~= "ocamllsp"
			end, ensure_installed)
			vim.list_extend(
				ensure_installed,
				{ "stylua", "clang-format", "gofumpt", "goimports", "ruff", "black", "prettier" }
			)
			require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

			require("mason-lspconfig").setup({
				handlers = {
					function(server_name)
						local server = servers[server_name] or {}
						server.capabilities = vim.tbl_deep_extend("force", {}, capabilities, server.capabilities or {})
						require("lspconfig")[server_name].setup(server)
					end,
				},
			})
		end,
	},
}
