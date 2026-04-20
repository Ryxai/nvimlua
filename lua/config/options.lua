vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local opt = vim.opt

opt.autoindent = true
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.expandtab = true

opt.number = true
opt.relativenumber = true
opt.lazyredraw = true
opt.showmatch = true

opt.wrap = false

opt.foldenable = true
opt.foldlevelstart = 99
opt.foldnestmax = 99
opt.foldmethod = "indent"

opt.list = true
opt.listchars = { tab = "▸ ", eol = "¬", trail = "⋯" }

opt.termguicolors = true

opt.cursorline = true
opt.cursorcolumn = true
opt.colorcolumn = "80"

opt.laststatus = 2
opt.showmode = false

opt.signcolumn = "yes"
opt.updatetime = 250
opt.timeoutlen = 300

opt.splitright = true
opt.splitbelow = true

opt.scrolloff = 4
opt.sidescrolloff = 8
opt.undofile = true
