vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/echasnovski/mini.nvim",
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

require("catppuccin").setup({})
require("mason").setup({})
require("lualine").setup({})

-- Автодополнение
require("mini.completion").setup({})
vim.lsp.config("*", { capabilities = require("mini.completion").get_lsp_capabilities() })

-- Подсветка (treesitter). Нужны tree-sitter CLI и gcc; если их нет, удали этот блок.
require("nvim-treesitter").install({ "c", "asm", "lua" })
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "c", "asm", "lua" },
	callback = function() vim.treesitter.start() end,
})
