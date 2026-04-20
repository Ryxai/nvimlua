return {
  -- Haskell: opinionated tooling — HLS client, hoogle, repl, DAP
  {
    "mrcjkb/haskell-tools.nvim",
    version = "^4",
    lazy = false,
    ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
    init = function()
      -- haskell-tools manages the LSP itself; don't double-start it via lspconfig.
      vim.g.haskell_tools = {
        hls = {
          on_attach = function(_, bufnr)
            local opts = function(desc) return { buffer = bufnr, desc = desc } end
            vim.keymap.set("n", "<leader>lh", "<cmd>lua vim.lsp.buf.hover()<CR>", opts("Hover"))
          end,
        },
      }
    end,
  },
  -- Haskell syntax fallback (kept; still loads cleanly under its old name)
  { "neovimhaskell/nvim-hs.vim", ft = { "haskell", "lhaskell" } },
  { "alx741/vim-hindent",        ft = { "haskell", "lhaskell" } },

  -- Rust: opinionated (supersedes manual rust_analyzer config)
  {
    "mrcjkb/rustaceanvim",
    version = "^5",
    lazy = false,
    ft = { "rust" },
  },

  -- Idris: syntax + basic filetype
  { "idris-hackers/idris-vim", ft = { "idris", "lidris" } },

  -- Coq: interactive proof mode (supersedes jvoorhis/coq.vim)
  { "whonore/Coqtail",         ft = { "coq", "v" } },

  -- Racket / Scheme / Lisp
  { "wlangstroth/vim-racket",  ft = { "racket", "scheme" } },

  -- LaTeX
  {
    "lervag/vimtex",
    lazy = false,
    ft = { "tex", "latex", "bib" },
    init = function()
      vim.g.vimtex_view_method = "zathura"
      vim.g.vimtex_compiler_method = "latexmk"
    end,
  },
}
