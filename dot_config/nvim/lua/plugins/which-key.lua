return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "modern",
		spec = {
			{ "<leader>a", group = "Claude Code" },
			{ "<leader>b", group = "tabs" },
			{ "<leader>c", group = "code" },
			{ "<leader>d", group = "debug" },
			{ "<leader>f", group = "find" },
			{ "<leader>g", group = "git / goto" },
			{ "<leader>q", group = "quit" },
			{ "<leader>s", group = "session" },
			{ "<leader>t", group = "test" },
			{ "<leader>x", group = "problems" },
			{ "<leader>u", group = "toggle" },
			{ "<leader>w", group = "window" },
		},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Keys for this buffer",
		},
	},
}
