return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	lazy = false,
	opts = {
		close_if_last_window = true,
		filesystem = {
			follow_current_file = { enabled = true },
			use_libuv_file_watcher = true, -- refresh when files change on disk
			filtered_items = {
				hide_dotfiles = false,
				hide_gitignored = false,
			},
		},
	},
	config = function(_, opts)
		require("neo-tree").setup(opts)
		vim.keymap.set("n", "<C-n>", "<cmd>Neotree filesystem toggle reveal left<CR>", { desc = "Toggle file tree" })
		vim.keymap.set("n", "<leader>e", "<cmd>Neotree filesystem toggle reveal left<CR>", { desc = "Toggle file tree" })
	end,
}
