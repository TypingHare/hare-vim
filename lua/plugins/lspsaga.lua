use {
    'https://github.com/nvimdev/lspsaga.nvim',
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/nvim-tree/nvim-web-devicons',
}

require('lspsaga').setup {
    lightbulb = {
        enable = false,
    },
    symbol_in_winbar = {
        enable = false,
    },
}

-- Create a floating terminal window.
vim.keymap.set(
    'n',
    '<leader>tf',
    ':Lspsaga term_toggle<CR>',
    { silent = true, desc = 'Create floating terminal' }
)

-- Display a code-action box under the cursor.
vim.keymap.set(
    'n',
    '<leader><Cr>',
    ':Lspsaga code_action<CR>',
    { silent = true, desc = 'Code action' }
)

-- Show diagnostics under the cursor.
vim.keymap.set(
    'n',
    '<leader>cd',
    ':Lspsaga show_line_diagnostics<CR>',
    { silent = true, desc = 'Show diagnostic' }
)

-- Show diagnostics for the next position.
vim.keymap.set(
    'n',
    ']d',
    ':Lspsaga diagnostic_jump_next<CR>',
    { silent = true, desc = 'Show next diagnostic' }
)

-- Show diagnostics for the previous position.
vim.keymap.set(
    'n',
    ']D',
    ':Lspsaga diagnostic_jump_prev<CR>',
    { silent = true, desc = 'Show previous diagnostic' }
)
