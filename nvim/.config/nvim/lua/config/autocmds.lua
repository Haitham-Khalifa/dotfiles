local aucmd = vim.api.nvim_create_autocmd
local group = vim.api.nvim_create_augroup("user_config", { clear = true })

-- Highlight on yank
aucmd("TextYankPost", {
	group = group,
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Restore cursor position
aucmd("BufReadPost", {
	group = group,
	callback = function(ev)
		if vim.bo[ev.buf].filetype == "gitcommit" then
			return
		end
		local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
		if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- Equalize splits on terminal resize
aucmd("VimResized", { group = group, command = "tabdo wincmd =" })

-- Reload files changed outside Neovim
aucmd({ "FocusGained", "TermClose", "TermLeave" }, { group = group, command = "checktime" })

-- Close helper windows with q
aucmd("FileType", {
	group = group,
	pattern = { "help", "qf", "man", "checkhealth", "lspinfo", "notify" },
	callback = function(ev)
		vim.bo[ev.buf].buflisted = false
		vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true })
	end,
})
