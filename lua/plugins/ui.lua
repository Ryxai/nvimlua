return {
  { "nvim-tree/nvim-web-devicons", lazy = true },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "nord",
        icons_enabled = true,
        component_separators = { left = "", right = "" },
        section_separators    = { left = "", right = "" },
        globalstatus = true,
      },
    },
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    event = { "BufReadPost", "BufNewFile" },
    main = "ibl",
    opts = {
      indent = { char = "│" },
      scope = { enabled = true, show_start = false },
    },
  },

  {
    "HiPhish/rainbow-delimiters.nvim",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      local rd = require("rainbow-delimiters")
      vim.g.rainbow_delimiters = {
        strategy = {
          [""] = rd.strategy["global"],
          vim   = rd.strategy["local"],
        },
        query = {
          [""]       = "rainbow-delimiters",
          lua        = "rainbow-blocks",
          haskell    = "rainbow-delimiters",
          racket     = "rainbow-delimiters",
          scheme     = "rainbow-delimiters",
          clojure    = "rainbow-delimiters",
          lisp       = "rainbow-delimiters",
          idris      = "rainbow-delimiters",
        },
        highlight = {
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
        },
      }
    end,
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      spec = {
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>d", group = "debug" },
        { "<leader>s", group = "substitute/symbols" },
        { "<leader>c", group = "claude code" },
        { "<leader>x", group = "trouble" },
        { "<leader>l", group = "lsp" },
      },
    },
  },

  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {},
  },
}
