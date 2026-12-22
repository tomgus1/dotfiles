return {
	{
		"nvim-telescope/telescope-ui-select.nvim",
	},
	{
		"nvim-telescope/telescope.nvim",
		tag = "v0.2.1",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
			},
		},
		config = function()
			local telescope = require("telescope")
			local builtin = require("telescope.builtin")

			telescope.setup({
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
				},
			})

			telescope.load_extension("fzf")
			telescope.load_extension("ui-select")

			local map = vim.keymap.set
			map("n", "<C-p>", builtin.find_files, { desc = "Find files" })
			map("n", "<leader><leader>", builtin.oldfiles, { desc = "Recent files" })
			map("n", "<leader>ff", builtin.find_files, { desc = "Files" })
			map("n", "<leader>fg", builtin.live_grep, { desc = "Grep in project" })
			map("n", "<leader>fw", builtin.grep_string, { desc = "Grep word under cursor" })
			map("n", "<leader>fb", builtin.buffers, { desc = "Open buffers" })
			map("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })
			map("n", "<leader>fd", builtin.diagnostics, { desc = "Diagnostics" })
			map("n", "<leader>fs", builtin.lsp_document_symbols, { desc = "Symbols in file" })
			map("n", "<leader>fS", builtin.lsp_dynamic_workspace_symbols, { desc = "Symbols in project" })
			map("n", "<leader>fh", builtin.help_tags, { desc = "Help" })
			map("n", "<leader>fk", builtin.keymaps, { desc = "Keymaps" })
			map("n", "<leader>fc", builtin.commands, { desc = "Commands" })
			map("n", "<leader>f:", builtin.command_history, { desc = "Command history" })
			map("n", "<leader>f.", builtin.resume, { desc = "Resume last search" })
			map("n", "<leader>/", builtin.current_buffer_fuzzy_find, { desc = "Search in file" })
			map("n", "<leader>fn", function()
				builtin.find_files({ cwd = vim.fn.stdpath("config") })
			end, { desc = "Neovim config files" })
		end,
	},
}
