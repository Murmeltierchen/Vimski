return {
	{
		"williamboman/mason.nvim",
		lazy = false,
		config = function()
			require("mason").setup()
		end,
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		lazy = false,
		opts = {
			ensure_installed = {
				"delve",
				"eslint_d",
				"gofumpt",
				"goimports-reviser",
				"golangci-lint",
				"prettierd",
				"stylua",
			},
		},
	},
	{
		"williamboman/mason-lspconfig.nvim",
		lazy = false,
		opts = {
			auto_install = true,
			ensure_installed = {
				"gopls",
				"html",
				"lua_ls",
				"ts_ls",
				"intelephense",
			},
		},
	},
	{
		"neovim/nvim-lspconfig",
		lazy = false,
		config = function()
			local capabilities = require("blink.cmp").get_lsp_capabilities()
			local ok, intelephenseKey = pcall(require, "secrets.intelephense-licence")

			vim.lsp.config("gopls", { capabilities = capabilities })
			vim.lsp.config("html", { capabilities = capabilities })
			vim.lsp.config("lua_ls", { capabilities = capabilities })
			vim.lsp.config("ts_ls", { capabilities = capabilities })
			vim.lsp.config("intelephense", {
				capabilities = capabilities,
				root_dir = vim.fn.getcwd(),

				init_options = {
					licenceKey = ok and intelephenseKey or nil,
				},

				settings = {
					intelephense = {
						stubs = {
							"apache",
							"bcmath",
							"bz2",
							"calendar",
							"com_dotnet",
							"Core",
							"ctype",
							"curl",
							"date",
							"dba",
							"dom",
							"enchant",
							"exif",
							"FFI",
							"fileinfo",
							"filter",
							"fpm",
							"ftp",
							"gd",
							"gettext",
							"gmp",
							"hash",
							"iconv",
							"imap",
							"intl",
							"json",
							"ldap",
							"libxml",
							"mbstring",
							"meta",
							"mysqli",
							"oci8",
							"odbc",
							"openssl",
							"pcntl",
							"pcre",
							"PDO",
							"pdo_ibm",
							"pdo_mysql",
							"pdo_pgsql",
							"pdo_sqlite",
							"pgsql",
							"Phar",
							"posix",
							"pspell",
							"readline",
							"random",
							"redis",
							"Reflection",
							"session",
							"shmop",
							"SimpleXML",
							"snmp",
							"soap",
							"sockets",
							"sodium",
							"SPL",
							"sqlite3",
							"standard",
							"superglobals",
							"sysvmsg",
							"sysvsem",
							"sysvshm",
							"tidy",
							"tokenizer",
							"xml",
							"xmlreader",
							"xmlrpc",
							"xmlwriter",
							"xsl",
							"Zend OPcache",
							"zip",
							"zlib",
						},
					},
				},
			})

			vim.lsp.enable("gopls")
			vim.lsp.enable("html")
			vim.lsp.enable("lua_ls")
			vim.lsp.enable("ts_ls")
			vim.lsp.enable("intelephense")

			local builtin = require("telescope.builtin")

			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "<leader>i", builtin.lsp_implementations, { desc = "Show implementations" })

			vim.keymap.set("n", "<C-d>", function()
				local clients = vim.lsp.get_clients({ bufnr = 0, method = "textDocument/definition" })
				if #clients == 0 then
					return
				end

				local params = vim.lsp.util.make_position_params(0, clients[1].offset_encoding)

				vim.lsp.buf_request(0, "textDocument/definition", params, function(err, result, ctx, config)
					if err or not result or vim.tbl_isempty(result) then
						builtin.lsp_references({ include_declaration = false })
						return
					end

					local locations = vim.islist(result) and result or { result }
					local current_uri = vim.uri_from_bufnr(0)
					local current_line = vim.api.nvim_win_get_cursor(0)[1] - 1

					if #locations == 1 then
						local loc = locations[1]
						local target_uri = loc.uri or loc.targetUri
						local target_range = loc.targetSelectionRange or loc.range or loc.targetRange

						if target_uri == current_uri and target_range.start.line == current_line then
							builtin.lsp_references({ include_declaration = false })
							return
						end

						local client = vim.lsp.get_client_by_id(ctx.client_id)
						local encoding = client and client.offset_encoding or "utf-16"
						vim.lsp.util.show_document(loc, encoding, { focus = true })
					else
						builtin.lsp_definitions()
					end
				end)
			end, { desc = "Go to Definition or References" })

			vim.keymap.set({ "n", "v" }, "<leader>pa", vim.lsp.buf.code_action, { desc = "Code Actions" })
			vim.keymap.set("n", "<leader>pd", vim.lsp.buf.declaration, { desc = "Go to Declaration" })
			vim.keymap.set("n", "<leader>pt", vim.lsp.buf.type_definition, { desc = "Go to Type Definition" })
			vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename" })

			vim.api.nvim_set_hl(0, "LspInlayHint", {
				fg = "#5e6c79",
				bg = "NONE",
				italic = true,
			})
			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(event)
					local client = vim.lsp.get_client_by_id(event.data.client_id)
					if client and client.server_capabilities.inlayHintProvider then
						vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
						vim.keymap.set("n", "<leader>ph", function()
							local current_state = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
							vim.lsp.inlay_hint.enable(not current_state, { bufnr = 0 })
						end, { buffer = event.buf })
					end
				end,
			})
			vim.keymap.set("n", "<leader>ph", function()
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
			end)

			vim.opt.foldmethod = "expr"
			vim.opt.foldexpr = "v:lua.vim.lsp.foldexpr()"
			vim.opt.foldlevel = 99
			vim.opt.foldlevelstart = 99
			vim.keymap.set("n", "<CR>", "za")
		end,
	},
}
