-- Language servers (Mason installs them; Neovim's built-in client runs them).
local servers = {
	lua_ls = {
		settings = {
			Lua = {
				diagnostics = {
					globals = { "vim" },
				},
			},
		},
	},
	ts_ls = {},
	eslint = {},
	html = {},
	cssls = {},
	jsonls = {},
	yamlls = {},
	pyright = {},
	ruff = {
		-- Leave hover to pyright.
		on_attach = function(client)
			client.server_capabilities.hoverProvider = false
		end,
	},
	terraformls = {},
	dockerls = {},
	bashls = {},
	rust_analyzer = {},
}

-- Non-LSP tools Mason should install (formatters, debug adapters).
local tools = {
	"stylua",
	"prettier",
	"shfmt",
	"debugpy",
}

return {
	{
		"mason-org/mason.nvim",
		lazy = false,
		opts = {},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		lazy = false,
		opts = {
			ensure_installed = tools,
		},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		lazy = false,
		dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
		opts = {
			ensure_installed = vim.tbl_keys(servers),
			-- Enables every installed server automatically.
			automatic_enable = true,
		},
	},
	{
		"neovim/nvim-lspconfig",
		lazy = false,
		config = function()
			vim.lsp.config("*", {
				capabilities = require("cmp_nvim_lsp").default_capabilities(),
			})

			for server, config in pairs(servers) do
				vim.lsp.config(server, config)
			end

			-- Keys that exist only where a language server is attached.
			-- Built in as well: K hover, grn rename, gra actions, grr references,
			-- gri implementation, gO symbols, ]d / [d next/previous diagnostic.
			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local buf = args.buf
					local function map(keys, fn, desc, mode)
						vim.keymap.set(mode or "n", keys, fn, { buffer = buf, desc = desc })
					end

					-- From the Neovim for Newbs series
					map("<leader>gd", vim.lsp.buf.definition, "Go to definition")
					map("<leader>gr", vim.lsp.buf.references, "References")

					map("gd", vim.lsp.buf.definition, "Go to definition")
					map("gD", vim.lsp.buf.declaration, "Go to declaration")
					map("<F12>", vim.lsp.buf.definition, "Go to definition")
					map("<F2>", vim.lsp.buf.rename, "Rename symbol")
					map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
					map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "v" })
					map("<leader>ci", function()
						require("telescope.builtin").lsp_implementations()
					end, "Implementations")
					map("<leader>cR", function()
						require("telescope.builtin").lsp_references()
					end, "References")
					map("<leader>uh", function()
						vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
					end, "Toggle inlay hints")
				end,
			})
		end,
	},
}
