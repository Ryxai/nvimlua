return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      { "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
      "theHamsta/nvim-dap-virtual-text",
      {
        "jay-babu/mason-nvim-dap.nvim",
        dependencies = { "williamboman/mason.nvim" },
        opts = {
          ensure_installed = { "python", "codelldb", "delve" },
          automatic_installation = true,
          handlers = {},
        },
      },
      {
        "mfussenegger/nvim-dap-python",
        config = function()
          local path = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"
          if vim.fn.filereadable(path) == 1 then
            require("dap-python").setup(path)
          end
        end,
      },
      { "leoluz/nvim-dap-go", opts = {} },
    },
    keys = {
      { "<leader>dc", function() require("dap").continue() end,          desc = "Continue" },
      { "<leader>dn", function() require("dap").step_over() end,         desc = "Step over" },
      { "<leader>di", function() require("dap").step_into() end,         desc = "Step into" },
      { "<leader>do", function() require("dap").step_out() end,          desc = "Step out" },
      { "<leader>dr", function() require("dap").repl.open() end,         desc = "REPL" },
      { "<leader>dl", function() require("dap").run_last() end,          desc = "Run last" },
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      dapui.setup({})
      require("nvim-dap-virtual-text").setup({})

      dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui_config"]     = function() dapui.close() end

      vim.fn.sign_define("DapBreakpoint",          { text = "●", texthl = "DiagnosticError" })
      vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn"  })
      vim.fn.sign_define("DapLogPoint",            { text = "◆", texthl = "DiagnosticInfo"  })
      vim.fn.sign_define("DapStopped",             { text = "▶", texthl = "DiagnosticOk"    })
    end,
  },
}
