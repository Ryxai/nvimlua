return {
  {
    "shaunsingh/nord.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.g.nord_disable_background = true
      vim.g.nord_italic = true
      vim.g.nord_borders = true
      require("nord").set()
      vim.cmd.highlight({ "Normal", "guibg=NONE", "ctermbg=NONE" })
      vim.cmd.highlight({ "NormalNC", "guibg=NONE", "ctermbg=NONE" })
    end,
  },
}
