vim.g.mapleader = " "

-- buffers
vim.keymap.set("n", "<leader>.", ":bn<cr>")
vim.keymap.set("n", "<leader>,", ":bp<cr>")
vim.keymap.set("n", "<leader>x", ":bd<cr>")
-- yank to clipboard
vim.keymap.set({"n", "v"}, "<leader>y", [["+y]])
-- black python formatting
vim.keymap.set("n", "<leader>fmp", ":silent !black %<cr>")

vim.keymap.set("n", "<leader>l", ":let @+ = expand('%:p')<cr>")
