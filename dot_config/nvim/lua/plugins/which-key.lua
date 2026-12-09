-- Press Space (or g, ], [, etc.) and wait: a popup lists what you can press next.
return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "modern",
		spec = {
			{ "<leader>a", group = "AI" },
			{ "<leader>b", group = "buffer" },
			{ "<leader>c", group = "code" },
			{ "<leader>d", group = "debug" },
			{ "<leader>f", group = "find" },
			{ "<leader>g", group = "git / goto" },
			{ "<leader>t", group = "terminal" },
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
