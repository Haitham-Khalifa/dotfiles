return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			-- Completion capabilities for every server configured via vim.lsp.config
			vim.lsp.config("*", {
				capabilities = require("cmp_nvim_lsp").default_capabilities(),
			})

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						completion = { callSnippet = "Replace" },
						workspace = { checkThirdParty = false },
						telemetry = { enable = false },
					},
				},
			})

			require("mason").setup({ ui = { border = "rounded" } })

			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls",
					"clangd",
					"html",
					"cssls",
					"ts_ls",
					"jdtls",
					"emmet_language_server",
					"pyright",
					"jsonls",
					"yamlls",
					"lemminx", -- XML (pom.xml etc.)
				},
				-- Installed servers are enabled automatically (no manual vim.lsp.enable loop).
				-- jdtls is started by nvim-jdtls from ftplugin/java.lua, so exclude it here.
				automatic_enable = { exclude = { "jdtls" } },
			})

			vim.diagnostic.config({
				severity_sort = true,
				update_in_insert = false,
				virtual_text = { spacing = 2, source = "if_many" },
				float = { border = "rounded", source = true },
			})

			-- Built-in 0.11+ defaults you already have: K (hover), grn (rename), gra (code action),
			-- grr (references), gri (implementation), grt (type def), gO (symbols), [d / ]d.
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
				callback = function(ev)
					local function map(mode, lhs, rhs, desc)
						vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
					end
					map("n", "gd", vim.lsp.buf.definition, "Go to definition")
					map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
					map("n", "gy", vim.lsp.buf.type_definition, "Go to type definition")
					map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
					map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
					map("n", "<leader>cd", vim.diagnostic.open_float, "Line diagnostics")

					local client = vim.lsp.get_client_by_id(ev.data.client_id)
					if client and client:supports_method("textDocument/inlayHint") then
						map("n", "<leader>ch", function()
							local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
							vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
						end, "Toggle inlay hints")
					end
				end,
			})
		end,
	},

	-- Neovim API completion/docs for Lua (replaces manual VIMRUNTIME library config)
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
}
