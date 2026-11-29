-- Installs formatters, debug adapters and Java extras that conform/dap/jdtls expect
return {
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	dependencies = { "mason-org/mason.nvim" },
	event = "VeryLazy",
	config = function()
		require("mason-tool-installer").setup({
			ensure_installed = {
				-- formatters
				"stylua",
				"prettier",
				"clang-format",
				"google-java-format",
				"ruff",
				-- debug adapters
				"codelldb",
				"debugpy",
				"java-debug-adapter",
				"java-test",
			},
			run_on_start = false, -- VeryLazy fires after VimEnter, so trigger manually below
		})
		vim.cmd("MasonToolsInstall")
	end,
}
