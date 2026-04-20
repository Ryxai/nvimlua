local map = vim.keymap.set

-- Preserved from original init.vim
map("i", "jj", "<Esc>")
map("t", "<Esc>", [[<C-\><C-n>]])
map("t", "jj", [[<C-\><C-n>]])

-- File tree toggle (original: <space><leader>, leader was \)
map("n", "<Space>\\", ":NvimTreeToggle<CR>", { desc = "Toggle file tree" })

-- Terminal in new tab (original: <space><space><leader>, leader was \)
map("n", "<Space><Space>\\", ":tabedit term://bash<CR>", { desc = "Terminal in new tab" })

-- Relocated find-replace (was gr/gR; LSP reserves gr for references)
map("n", "<leader>sr", [[gd[{V%::s/<C-R>///gc<left><left><left>]], { desc = "Substitute word (local scope)" })
map("n", "<leader>sR", [[gD:%s/<C-R>///gc<left><left><left>]], { desc = "Substitute word (global)" })

-- Telescope
map("n", "<leader>ff", ":Telescope find_files<CR>",           { desc = "Find files" })
map("n", "<leader>fg", ":Telescope live_grep<CR>",            { desc = "Live grep" })
map("n", "<leader>fb", ":Telescope buffers<CR>",              { desc = "Buffers" })
map("n", "<leader>fh", ":Telescope help_tags<CR>",            { desc = "Help tags" })
map("n", "<leader>fs", ":Telescope lsp_document_symbols<CR>", { desc = "Document symbols" })

-- Git
map("n", "<leader>gs", ":Git<CR>",                { desc = "Git status (fugitive)" })
map("n", "<leader>gb", ":Gitsigns blame_line<CR>", { desc = "Blame line" })
map("n", "<leader>gd", ":DiffviewOpen<CR>",       { desc = "Diffview open" })
map("n", "<leader>gD", ":DiffviewClose<CR>",      { desc = "Diffview close" })
map("n", "<leader>gn", ":Neogit<CR>",             { desc = "Neogit" })

-- DAP
map("n", "<F5>",  function() require("dap").continue() end)
map("n", "<F10>", function() require("dap").step_over() end)
map("n", "<F11>", function() require("dap").step_into() end)
map("n", "<F12>", function() require("dap").step_out() end)
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Toggle breakpoint" })
map("n", "<leader>du", function() require("dapui").toggle() end,           { desc = "Toggle DAP UI" })

-- Trouble
map("n", "<leader>xx", ":Trouble diagnostics toggle<CR>", { desc = "Trouble diagnostics" })

-- Claude Code
map({ "n", "v" }, "<leader>cc", ":ClaudeCode<CR>",         { desc = "Toggle Claude Code" })
map("v",          "<leader>cs", ":ClaudeCodeSend<CR>",     { desc = "Send selection to Claude Code" })
map("n",          "<leader>cf", ":ClaudeCodeFocus<CR>",    { desc = "Focus Claude Code" })

-- Quality of life
map("n", "<Esc>", ":nohlsearch<CR>", { desc = "Clear search highlight" })
