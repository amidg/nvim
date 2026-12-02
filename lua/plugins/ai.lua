local hermes_launcher = vim.fn.expand("~/.local/bin/hermes")

local function hermes_acp_adapter()
  local helpers = require("codecompanion.adapters.acp.helpers")

  return {
    name = "hermes",
    formatted_name = "Hermes",
    type = "acp",
    roles = {
      llm = "assistant",
      user = "user",
    },
    -- No `-p`: Hermes picks the profile from HERMES_HOME, which the shell
    -- hook (~/.hermes/scripts/inext-profile.sh) sets for IndustrialNext dirs.
    commands = {
      default = { hermes_launcher, "acp" },
    },
    defaults = {
      mcpServers = {},
      timeout = 120000,
      session_config_options = {
        model = "custom:qwen3.8-flash-next",
      },
    },
    parameters = {
      protocolVersion = 1,
      clientCapabilities = {
        fs = { readTextFile = true, writeTextFile = true },
      },
      clientInfo = {
        name = "CodeCompanion.nvim",
        version = "1.0.0",
      },
    },
    handlers = {
      lifecycle = {
        setup = function()
          return true
        end,
        auth = function()
          return true
        end,
      },
      request = {
        build_messages = helpers.build_messages,
      },
    },
  }
end

return {
  {
    "olimorris/codecompanion.nvim",
    version = "^20.0.0",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    keys = {
      { "<leader>hc", "<cmd>CodeCompanionChat Toggle<cr>", desc = "Hermes chat toggle" },
      { "<leader>ha", "<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "Hermes actions" },
      { "<leader>hs", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "Add selection to Hermes chat" },
    },
    opts = {
      interactions = {
        chat = {
          adapter = "hermes",
        },
      },
      adapters = {
        acp = {
          hermes = hermes_acp_adapter,
        },
      },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      file_types = {
        "markdown",
        "norg",
        "rmd",
        "org",
        "codecompanion",
        "codecompanion_chat_input",
      },
    },
  },
}
