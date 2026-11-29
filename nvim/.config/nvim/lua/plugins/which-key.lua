return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		spec = {
			{ "<leader>b", group = "buffer" },
			{ "<leader>c", group = "code", mode = { "n", "v" } },
			{ "<leader>d", group = "debug", mode = { "n", "v" } },
			{ "<leader>f", group = "find" },
			{ "<leader>g", group = "git" },
			{ "<leader>h", group = "hunks", mode = { "n", "v" } },
			{ "<leader>j", group = "java", mode = { "n", "v" } },
			{ "<leader>m", group = "markdown" },
			{ "<leader>q", group = "quit" },
			{ "<leader>x", group = "trouble" },
		},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer-local keymaps",
		},
	},
}
