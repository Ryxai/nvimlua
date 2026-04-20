return {
  {
    "williamboman/mason.nvim",
    cmd = { "Mason", "MasonUpdate", "MasonInstall" },
    build = ":MasonUpdate",
    opts = {
      ui = { border = "rounded" },
    },
  },

  {
    "williamboman/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "lua_ls",
        "pyright",
        "ruff",
        "ts_ls",
        "eslint",
        "html",
        "cssls",
        "jsonls",
        "yamlls",
        "rust_analyzer",
        "gopls",
        "clangd",
        "texlab",
        "marksman",
        "hls",
      },
      automatic_installation = true,
    },
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "stylua",
        "prettierd",
        "eslint_d",
        "markdownlint-cli2",
        "clang-format",
        "hlint",
        "latexindent",
        "debugpy",
        "codelldb",
      },
      auto_update = false,
      run_on_start = true,
    },
  },

  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Keymaps on LspAttach
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("ryxai_lsp_attach", { clear = true }),
        callback = function(ev)
          local opts = function(desc) return { buffer = ev.buf, desc = desc } end
          local map = vim.keymap.set
          map("n", "gd",         vim.lsp.buf.definition,      opts("Go to definition"))
          map("n", "gD",         vim.lsp.buf.declaration,     opts("Go to declaration"))
          map("n", "gr",         vim.lsp.buf.references,      opts("Find references"))
          map("n", "gi",         vim.lsp.buf.implementation,  opts("Go to implementation"))
          map("n", "gt",         vim.lsp.buf.type_definition, opts("Go to type definition"))
          map("n", "K",          vim.lsp.buf.hover,           opts("Hover"))
          map("n", "<C-k>",      vim.lsp.buf.signature_help,  opts("Signature help"))
          map("n", "<leader>rn", vim.lsp.buf.rename,          opts("Rename"))
          map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts("Code action"))
          map("n", "<leader>ld", vim.diagnostic.open_float,   opts("Line diagnostics"))
          map("n", "[d",         vim.diagnostic.goto_prev,    opts("Prev diagnostic"))
          map("n", "]d",         vim.diagnostic.goto_next,    opts("Next diagnostic"))
        end,
      })

      -- Per-server overrides; everything else uses defaults.
      local servers = {
        lua_ls = {
          settings = {
            Lua = {
              workspace = { checkThirdParty = false },
              telemetry = { enable = false },
              diagnostics = { globals = { "vim" } },
            },
          },
        },
        hls = {
          filetypes = { "haskell", "lhaskell", "cabal" },
        },
      }

      local mason_lsp = require("mason-lspconfig")
      local installed = mason_lsp.get_installed_servers and mason_lsp.get_installed_servers() or {}
      for _, name in ipairs(installed) do
        local cfg = servers[name] or {}
        cfg.capabilities = capabilities
        vim.lsp.config(name, cfg)
        vim.lsp.enable(name)
      end

      -- Diagnostic presentation
      vim.diagnostic.config({
        virtual_text = { prefix = "●" },
        severity_sort = true,
        float = { border = "rounded", source = "if_many" },
      })
    end,
  },
}
