return {
	"catppuccin/nvim",
	lazy = false,
	name = "catppuccin",
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "mocha",
			-- Let the terminal's frosted grey background show through,
			-- so Neovim matches the shell exactly.
			transparent_background = true,
			float = { transparent = true },
			-- Where Catppuccin still paints a background (sidebars, status line,
			-- popups), use MacTahoe greys instead of Mocha's navy.
			color_overrides = {
				mocha = {
					base = "#242424",
					mantle = "#1e1e1e",
					crust = "#181818",
				},
			},
		})
		vim.cmd.colorscheme("catppuccin")
	end,
}
