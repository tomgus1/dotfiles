return {
	"akinsho/bufferline.nvim",
	version = "*",
	event = "VeryLazy",
	dependencies = { "nvim-tree/nvim-web-devicons", "nvim-mini/mini.bufremove" },
	keys = {
		{
			"<leader>bd",
			function()
				require("mini.bufremove").delete(0, false)
			end,
			desc = "Close tab",
		},
		{ "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous tab" },
		{ "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next tab" },
		{ "<A-,>", "<cmd>BufferLineMovePrev<cr>", desc = "Move tab left" },
		{ "<A-.>", "<cmd>BufferLineMoveNext<cr>", desc = "Move tab right" },
		{ "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Pin tab" },
		{ "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other tabs" },
		{ "<leader>bl", "<cmd>BufferLineCloseLeft<cr>", desc = "Close tabs to the left" },
		{ "<leader>br", "<cmd>BufferLineCloseRight<cr>", desc = "Close tabs to the right" },
		{ "<leader>bb", "<cmd>BufferLinePick<cr>", desc = "Pick a tab" },
	},
	config = function()
		require("bufferline").setup({
			highlights = require("catppuccin.special.bufferline").get_theme(),
			options = {
				close_command = function(n)
					require("mini.bufremove").delete(n, false)
				end,
				right_mouse_command = function(n)
					require("mini.bufremove").delete(n, false)
				end,
				diagnostics = "nvim_lsp",
				always_show_bufferline = true,
				offsets = {
					{ filetype = "neo-tree", text = "Explorer", text_align = "left", separator = true },
				},
			},
		})
	end,
}
