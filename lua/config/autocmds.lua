local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Idris: 2-space indentation (preserved from original)
autocmd("FileType", {
	group = augroup("ryxai_idris", { clear = true }),
	pattern = "idris",
	callback = function()
		vim.bo.tabstop = 2
		vim.bo.softtabstop = 2
	end,
})

-- Highlight yanked text briefly
autocmd("TextYankPost", {
	group = augroup("ryxai_yank_highlight", { clear = true }),
	callback = function()
		vim.highlight.on_yank({ timeout = 150 })
	end,
})

-- Auto-open nvim-tree when nvim starts with no file args
autocmd("VimEnter", {
	group = augroup("ryxai_tree_autoopen", { clear = true }),
	callback = function(data)
		local is_real_file = vim.fn.filereadable(data.file) == 1
		local is_directory = vim.fn.isdirectory(data.file) == 1
		local no_name = data.file == "" and vim.bo[data.buf].buftype == ""
		if is_real_file or (no_name and not is_directory) then
			if is_real_file then
				return
			end
			if no_name then
				pcall(vim.cmd, "NvimTreeOpen")
			end
		elseif is_directory then
			vim.cmd.cd(data.file)
			pcall(vim.cmd, "NvimTreeOpen")
		end
	end,
})
