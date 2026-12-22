local ollama = vim.env.OLLAMA_HOST or "http://127.0.0.1:11434"
if not ollama:match("^https?://") then
	ollama = "http://" .. ollama
end

return {
	"milanglacier/minuet-ai.nvim",
	event = "InsertEnter",
	cmd = "Minuet",
	keys = {
		{ "<leader>ua", "<cmd>Minuet virtualtext toggle<cr>", desc = "Toggle AI suggestions" },
	},
	opts = {
		provider = "openai_fim_compatible",
		n_completions = 1,
		context_window = 1024,
		request_timeout = 3,
		provider_options = {
			openai_fim_compatible = {
				api_key = "TERM",
				name = "Ollama",
				end_point = ollama .. "/v1/completions",
				model = "qwen-inline:latest",
				optional = {
					max_tokens = 56,
					top_p = 0.9,
				},
			},
		},
		virtualtext = {
			auto_trigger_ft = { "*" },
			auto_trigger_ignore_ft = { "TelescopePrompt", "neo-tree", "neo-tree-popup", "fugitive", "gitcommit" },
			keymap = {
				accept = "<A-A>",
				accept_line = "<A-a>",
				accept_word = "<A-w>",
				next = "<A-]>",
				prev = "<A-[>",
				dismiss = "<A-e>",
			},
		},
	},
}
