return {
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    cmd = {
      "ClaudeCode", "ClaudeCodeFocus", "ClaudeCodeSend",
      "ClaudeCodeOpen", "ClaudeCodeClose",
      "ClaudeCodeDiffAccept", "ClaudeCodeDiffDeny",
    },
    opts = {
      terminal_cmd = "claude",
    },
    config = function(_, opts)
      require("claudecode").setup(opts)
    end,
  },

  -- claudecode.nvim uses snacks.nvim for its terminal & picker UI
  { "folke/snacks.nvim", lazy = true, opts = {} },
}
