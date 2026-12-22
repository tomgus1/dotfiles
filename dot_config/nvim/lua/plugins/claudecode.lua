local function has_previous_session()
	local base = vim.env.CLAUDE_CONFIG_DIR
	if not base or base == "" then
		base = vim.fn.expand("~/.claude")
	end
	local slug = (vim.fn.getcwd():gsub("[^%w]", "-"))
	return #vim.fn.glob(base .. "/projects/" .. slug .. "/*.jsonl", false, true) > 0
end

local function toggle_claude()
	vim.cmd(has_previous_session() and "ClaudeCode --continue" or "ClaudeCode")
end

return {
	"coder/claudecode.nvim",
	cmd = {
		"ClaudeCode",
		"ClaudeCodeFocus",
		"ClaudeCodeSelectModel",
		"ClaudeCodeAdd",
		"ClaudeCodeSend",
		"ClaudeCodeTreeAdd",
		"ClaudeCodeStatus",
		"ClaudeCodeStart",
		"ClaudeCodeStop",
		"ClaudeCodeOpen",
		"ClaudeCodeClose",
		"ClaudeCodeDiffAccept",
		"ClaudeCodeDiffDeny",
		"ClaudeCodeCloseAllDiffs",
	},
	opts = {
		terminal = {
			provider = "native",
			split_side = "right",
			split_width_percentage = 0.35,
			diff_split_width_percentage = 0.25,
		},
		diff_opts = {
			layout = "vertical",
			open_in_new_tab = true,
		},
	},
	keys = {
		{ "<leader>ac", toggle_claude, desc = "Toggle Claude (resumes this folder's chat)" },
		{ "<leader>an", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude (new chat if not running)" },
		{ "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
		{ "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume a session" },
		{ "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue last session" },
		{ "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select model" },
		{ "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current file" },
		{ "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection" },
		{
			"<leader>as",
			"<cmd>ClaudeCodeTreeAdd<cr>",
			desc = "Add file from tree",
			ft = { "neo-tree", "netrw" },
		},
		{ "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
		{ "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Reject diff" },
	},
}
