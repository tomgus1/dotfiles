return {
	{
		"tpope/vim-fugitive",
		cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit" },
		keys = {
			{ "<leader>gg", "<cmd>Git<CR>", desc = "Git status (fugitive)" },
		},
	},
	{
		"lewis6991/gitsigns.nvim",
		config = function()
			local gs = require("gitsigns")
			gs.setup()

			local map = vim.keymap.set
			map("n", "<leader>gp", gs.preview_hunk, { desc = "Preview hunk" })
			map("n", "<leader>gt", gs.toggle_current_line_blame, { desc = "Toggle line blame" })
			map("n", "<leader>gb", function()
				gs.blame_line({ full = true })
			end, { desc = "Blame line" })
			map("n", "<leader>gs", gs.stage_hunk, { desc = "Stage / unstage hunk" })
			map("n", "<leader>gR", gs.reset_hunk, { desc = "Reset hunk" })
			map("n", "<leader>gS", gs.stage_buffer, { desc = "Stage file" })
			map("n", "<leader>gD", gs.diffthis, { desc = "Diff file" })
			map("n", "]h", function()
				gs.nav_hunk("next")
			end, { desc = "Next git hunk" })
			map("n", "[h", function()
				gs.nav_hunk("prev")
			end, { desc = "Previous git hunk" })
		end,
	},
}
