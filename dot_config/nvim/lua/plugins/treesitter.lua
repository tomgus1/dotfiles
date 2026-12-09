-- nvim-treesitter's main branch only installs parsers; highlighting and
-- indentation are switched on per buffer below.
local ensure_installed = {
	"bash",
	"css",
	"diff",
	"dockerfile",
	"git_rebase",
	"gitcommit",
	"hcl",
	"html",
	"javascript",
	"json",
	"lua",
	"luadoc",
	"markdown",
	"markdown_inline",
	"python",
	"query",
	"regex",
	"rust",
	"sql",
	"terraform",
	"toml",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"yaml",
}

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		ts.install(ensure_installed)

		local function start(buf, lang)
			if pcall(vim.treesitter.start, buf, lang) then
				vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end
		end

		local available = nil

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if not lang then
					return
				end

				if vim.treesitter.language.add(lang) then
					start(args.buf, lang)
					return
				end

				-- No parser yet: install it if nvim-treesitter has one, then start.
				available = available or ts.get_available()
				if vim.tbl_contains(available, lang) then
					ts.install(lang):await(function()
						vim.schedule(function()
							if vim.api.nvim_buf_is_valid(args.buf) then
								start(args.buf, lang)
							end
						end)
					end)
				end
			end,
		})
	end,
}
