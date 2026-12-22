return {
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {},
	},
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		keys = {
			{ [[<C-\>]], "<cmd>1ToggleTerm direction=horizontal<CR>", mode = { "n", "i" }, desc = "Terminal" },
			{ "<leader>T", "<cmd>2ToggleTerm direction=float<CR>", desc = "Floating terminal" },
		},
		opts = {
			direction = "horizontal",
			size = 15,
		},
	},
}
