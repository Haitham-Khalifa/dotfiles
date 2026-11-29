local opt = vim.opt

-- UI
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.termguicolors = true
opt.wrap = false
opt.showmode = false -- lualine shows the mode
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.pumheight = 10
opt.colorcolumn = "100"
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.fillchars = { eob = " " }
opt.winborder = "rounded" -- Neovim 0.11+
opt.confirm = true

-- Indentation (smartindent only acts where treesitter's indentexpr isn't set)
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"

-- Splits
opt.splitright = true
opt.splitbelow = true

-- Files
opt.swapfile = false
opt.backup = false
opt.undofile = true

-- Timing
opt.updatetime = 250
opt.timeoutlen = 300

-- Misc
opt.mouse = "a"
opt.completeopt = "menu,menuone,noselect"

-- Treesitter folding (open by default)
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevelstart = 99

-- Wayland clipboard (needs wl-clipboard). Scheduled so it doesn't slow startup.
vim.schedule(function()
	opt.clipboard = "unnamedplus"
end)
