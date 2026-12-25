-- This module adds and sets up plugin for statusline, which often appears at the
-- bottom.

use {
    'https://github.com/nvim-lualine/lualine.nvim',
}

-- Disable the vanilla statusline.
vim.o.statusline = ' '

require('lualine').setup {
    options = {
        theme = 'auto',
        globalstatus = true,
    },
    sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch' },
        lualine_c = { 'filename' },
        lualine_x = { 'filetype' },
        lualine_y = { 'location' },
        lualine_z = {
            function()
                return os.date '%b %d | %H:%M'
            end,
        },
    },
}
