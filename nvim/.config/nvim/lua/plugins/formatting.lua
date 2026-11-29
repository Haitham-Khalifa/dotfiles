return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>cf",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = { "n", "v" },
			desc = "Format buffer",
		},
	},
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			javascript = { "prettier" },
			javascriptreact = { "prettier" },
			typescript = { "prettier" },
			typescriptreact = { "prettier" },
			html = { "prettier" },
			css = { "prettier" },
			json = { "prettier" },
			jsonc = { "prettier" },
			yaml = { "prettier" },
			markdown = { "prettier" },
			cpp = { "clang-format" },
			c = { "clang-format" },
			java = { "google-java-format" },
			python = { "ruff_format", "ruff_organize_imports" },
			["_"] = { "trim_whitespace" }, -- filetypes without a formatter
		},
		formatters = {
			-- Match your 4-space indent (defaults are 2)
			["google-java-format"] = { prepend_args = { "--aosp" } },
			["clang-format"] = { prepend_args = { "--style={BasedOnStyle: LLVM, IndentWidth: 4}" } },
		},
		format_on_save = {
			timeout_ms = 2000,
			lsp_format = "fallback",
		},
	},
}
