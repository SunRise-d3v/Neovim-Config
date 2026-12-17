local map = vim.keymap.set

map("n", "<leader>e", "<cmd>Explore<cr>", { desc = "File explorer" })
map("n", "<leader><Tab>", "<cmd>tabnext<cr>", { desc = "Next tab" })
map("n", "<leader>s", "<cmd>w<cr>", { desc = "Save" })
map("n", "<leader>r", "<cmd>restart<cr>", { desc = "Restart Neovim" })

-- Перемещение строк
map("n", "<C-Down>", ":m .+1<CR>==", { desc = "Move line down" })
map("n", "<C-Up>", ":m .-2<CR>==", { desc = "Move line up" })
map("i", "<C-Down>", "<Esc>:m .+1<CR>==gi", { desc = "Move line down" })
map("i", "<C-Up>", "<Esc>:m .-2<CR>==gi", { desc = "Move line up" })
map("v", "<C-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "<C-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Курсор по центру
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down, centered" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up, centered" })
map("n", "n", "nzzzv", { desc = "Next match, centered" })
map("n", "N", "Nzzzv", { desc = "Prev match, centered" })

-- Замена слова под курсором во всём файле
map("n", "<leader>R", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word" })

map("i", "<Tab>", function()
	if vim.fn.pumvisible() == 1 then
		local selected = vim.fn.complete_info({ "selected" }).selected
		return selected == -1 and "<C-n><C-y>" or "<C-y>"
	end
	return "<Tab>"
end, { expr = true, desc = "Accept completion or insert Tab" })

map("i", "<S-Tab>", function ()
	return vim.fn.pumvisible() == 1 and "<C-p>" or "S-Tab"
end, { expr = true, desc = "Previous completion item" })

map("i", "<CR>", function ()
	return vim.fn.pumvisible() == 1 and "<C-e><CR>" or "<CR>"
end, { expr = true, desc = "Newline, clolsing the completion menu" })
