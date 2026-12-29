-- This module adds and sets up plugins related to wrapping text.

use { 'https://github.com/andrewferrier/wrapping.nvim' }

require('wrapping').setup {
    -- Automatically set soft or hard based on a variety of heuristics.
    auto_set_mode_heuristically = true,
    -- On switching modes, no notifications are showed.
    notify_on_switch = false,
}

vim.keymap.set(
    'n',
    '<leader>cws',
    '<cmd>SoftWrapMode<CR>',
    { desc = 'Switch to soft wrapping mode' }
)

vim.keymap.set(
    'n',
    '<leader>cwh',
    '<cmd>HardWrapMode<CR>',
    { desc = 'Switch to hard wrapping mode' }
)
