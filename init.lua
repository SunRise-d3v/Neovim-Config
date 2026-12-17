require("config")
require("keymapping")
require("plugins")
require("lsp")

vim.cmd.colorscheme("catppuccin-macchiato")
vim.env.PATH = vim.fn.expand("~/.cargo/bin") .. ":" .. vim.env.PATH
