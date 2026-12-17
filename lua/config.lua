local opt = vim.opt

vim.g.mapleader = " "
vim.g.netrw_banner = 0

-- Интерфейс
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.wrap = false
opt.termguicolors = true
opt.winborder = "rounded"
opt.cmdheight = 0
opt.laststatus = 3
opt.showtabline = 2
opt.guicursor = "i:block"
opt.cursorline = true

-- Отступы
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.smartindent = true

-- Поиск
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false

-- Файлы
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.undodir = vim.fn.stdpath("data") .. "/undodir"

-- Прочее
opt.clipboard:append("unnamedplus")
opt.isfname:append("@-@")
opt.completeopt = { "menu", "menuone", "noselect", "popup" }

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking",
	callback = function() vim.hl.on_yank() end,
})
