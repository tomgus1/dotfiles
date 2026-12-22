return {
	"folke/persistence.nvim",
	lazy = false,
	opts = {},
	keys = {
		{
			"<leader>sr",
			function()
				require("persistence").load()
			end,
			desc = "Restore session for this folder",
		},
		{
			"<leader>sl",
			function()
				require("persistence").select()
			end,
			desc = "Pick a session",
		},
		{
			"<leader>sd",
			function()
				require("persistence").stop()
			end,
			desc = "Don't save this session",
		},
	},
	config = function(_, opts)
		local persistence = require("persistence")
		persistence.setup(opts)

		vim.api.nvim_create_autocmd("User", {
			pattern = "PersistenceSavePre",
			callback = function()
				pcall(vim.cmd, "Neotree close")
			end,
		})

		vim.api.nvim_create_autocmd("VimEnter", {
			once = true,
			nested = true,
			callback = function()
				local argc = vim.fn.argc()
				if argc == 0 or (argc == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1) then
					persistence.load()
					vim.cmd("Neotree filesystem show left")
				end
			end,
		})
	end,
}
