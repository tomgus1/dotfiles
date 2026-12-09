-- Debugging. nvim-dap also reads .vscode/launch.json, so existing VSCode
-- launch configurations work here too.
return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
		"mfussenegger/nvim-dap-python",
	},
	config = function()
		local dap = require("dap")
		local dapui = require("dapui")

		dapui.setup()

		-- Python: debugpy installed by Mason.
		require("dap-python").setup(vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python")

		dap.listeners.before.attach.dapui_config = function()
			dapui.open()
		end
		dap.listeners.before.launch.dapui_config = function()
			dapui.open()
		end
		dap.listeners.before.event_terminated.dapui_config = function()
			dapui.close()
		end
		dap.listeners.before.event_exited.dapui_config = function()
			dapui.close()
		end

		local map = vim.keymap.set
		-- Same F-keys as VSCode
		map("n", "<F5>", dap.continue, { desc = "Debug: start / continue" })
		map("n", "<F9>", dap.toggle_breakpoint, { desc = "Debug: toggle breakpoint" })
		map("n", "<F10>", dap.step_over, { desc = "Debug: step over" })
		map("n", "<F11>", dap.step_into, { desc = "Debug: step into" })

		map("n", "<leader>dt", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
		map("n", "<leader>dB", function()
			dap.set_breakpoint(vim.fn.input("Condition: "))
		end, { desc = "Conditional breakpoint" })
		map("n", "<leader>dc", dap.continue, { desc = "Start / continue" })
		map("n", "<leader>do", dap.step_over, { desc = "Step over" })
		map("n", "<leader>di", dap.step_into, { desc = "Step into" })
		map("n", "<leader>dO", dap.step_out, { desc = "Step out" })
		map("n", "<leader>dl", dap.run_last, { desc = "Run last" })
		map("n", "<leader>dq", dap.terminate, { desc = "Stop" })
		map("n", "<leader>du", dapui.toggle, { desc = "Toggle debug UI" })
		map({ "n", "v" }, "<leader>de", dapui.eval, { desc = "Evaluate expression" })
	end,
}
