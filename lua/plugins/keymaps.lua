-- Exit terminal mode with Esc
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit Insert mode" })
vim.keymap.set('t', "jk", [[<C-\><C-n>]], {desc = "Exit Terminal Mode"})
-- DIAGNOSTIC KEYMAPS
-- Show the error message in a floating window (like hovering in VS Code)
vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = "Show Error Message" })

-- Jump to the previous or next error
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = "Previous Error" })
vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = "Next Error" })

-- Open a list of all errors in the file (bottom panel)
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = "Open Error List" })
-- Map <leader>yp to copy the absolute file path to the system clipboard
vim.api.nvim_set_keymap('n', '<leader>yp', ':let @+ = expand("%:p")<CR>', { noremap = true, silent = true, desc = 'Copy absolute file path' })

-- Map <leader>yr to copy the relative file path to the system clipboard
vim.api.nvim_set_keymap('n', '<leader>yr', ':let @+ = expand("%")<CR>', { noremap = true, silent = true, desc = 'Copy relative file path' })

