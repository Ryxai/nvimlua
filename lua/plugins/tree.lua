return {
  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeOpen", "NvimTreeToggle", "NvimTreeFocus", "NvimTreeFindFile" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    init = function()
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1
    end,
    opts = {
      view = { width = 32, side = "left" },
      renderer = {
        group_empty = true,
        highlight_git = true,
        icons = {
          show = {
            file = true,
            folder = true,
            folder_arrow = true,
            git = true,
          },
        },
      },
      git = { enable = true, ignore = false },
      diagnostics = { enable = true, show_on_dirs = true },
      filters = { dotfiles = false },
      update_focused_file = { enable = true, update_root = false },
      actions = {
        open_file = { quit_on_open = false, resize_window = true },
      },
    },
  },
}
