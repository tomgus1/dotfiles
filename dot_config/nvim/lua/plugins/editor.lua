return {
	-- Close brackets and quotes as you type.
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {},
	},
	-- Terminal that toggles with Ctrl-\ (like Ctrl-` in VSCode).
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		keys = {
			{ [[<C-\>]], desc = "Toggle terminal" },
			{ "<leader>tf", "<cmd>ToggleTerm direction=float<CR>", desc = "Floating terminal" },
		},
		opts = {
			open_mapping = [[<C-\>]],
			direction = "horizontal",
			size = 15,
		},
	},
}
