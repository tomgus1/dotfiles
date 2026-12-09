return {
  "olimorris/codecompanion.nvim",
  version = "^19.0.0",
  cmd = {
    "CodeCompanion",
    "CodeCompanionActions",
    "CodeCompanionChat",
  },
  keys = {
    {
      "<leader>ai",
      "<cmd>CodeCompanion<cr>",
      mode = { "n", "v" },
      desc = "CodeCompanion Inline",
    },
    {
      "<leader>ac",
      "<cmd>CodeCompanionChat Toggle<cr>",
      mode = { "n", "v" },
      desc = "CodeCompanion Chat",
    },
    {
      "<leader>aa",
      "<cmd>CodeCompanionActions<cr>",
      mode = { "n", "v" },
      desc = "CodeCompanion Actions",
    },
  },
  opts = {
    adapters = {
      http = {
        ollama = function()
          return require("codecompanion.adapters").extend("ollama", {
            env = {
              url = vim.env.OLLAMA_HOST or "http://127.0.0.1:11434",
            },
            schema = {
              model = {
                default = "gemma-inline:latest",
              },
            },
          })
        end,
      },
    },
    interactions = {
      chat = {
        adapter = "ollama",
      },
      inline = {
        adapter = "ollama",
      },
      cmd = {
        adapter = "ollama",
      },
    },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
}

