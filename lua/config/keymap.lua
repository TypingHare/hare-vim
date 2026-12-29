-- This module sets basic keymaps. Note that plugin-specific keymaps and
-- language-specific should be set in plugin files and language files.

-- By mapping <Space> to <Nop>, space is prevented from triggering any default
-- behavior before it is used as <leader>.
vim.keymap.set('', '<Space>', '<Nop>')

-- Set <Space> as the leader key.
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set(
    'n',
    '<leader>qq',
    '<cmd>wa<CR>:qa<CR>',
    { desc = 'Save and Quit' }
)
vim.keymap.set(
    'n',
    '<leader>qf',
    '<cmd>wa<CR>:qa!<CR>',
    { desc = 'Save and Force Quit' }
)
