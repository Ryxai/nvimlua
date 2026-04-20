return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        haskell    = { "hlint" },
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescriptreact = { "eslint_d" },
        markdown   = { "markdownlint-cli2" },
      }

      vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("ryxai_lint", { clear = true }),
        callback = function()
          -- Try_lint silently no-ops for filetypes without a linter.
          require("lint").try_lint()
        end,
      })
    end,
  },
}
