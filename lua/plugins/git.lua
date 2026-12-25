-- This module adds and sets up Git related plugins.

use { 'https://github.com/lewis6991/gitsigns.nvim' }

require('gitsigns').setup {
    signs = {
        add = { text = '┃' },
        change = { text = '┃' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
        untracked = { text = '┆' },
    },
}
