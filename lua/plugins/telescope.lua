return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
        cond = function() return vim.fn.executable("make") == 1 end,
      },
    },
    opts = {
      defaults = {
        path_display = { "truncate" },
        layout_strategy = "horizontal",
        layout_config = { horizontal = { preview_width = 0.55 } },
        sorting_strategy = "ascending",
        prompt_prefix = "  ",
        selection_caret = " ",
      },
      pickers = {
        find_files = { hidden = true },
      },
    },
    config = function(_, opts)
      local telescope = require("telescope")
      telescope.setup(opts)
      pcall(telescope.load_extension, "fzf")
    end,
  },
}
