-- This module adds and sets up Quality-of-Life (QoL) plugins.

use {
    'https://github.com/folke/which-key.nvim',
}

-- Enables a timeout when waiting for a mapped key sequence to complete.
-- vim.opt.timeout = true
-- vim.opt.timeoutlen = 200

require('which-key').setup {
    preset = 'helix',
    delay = 0,
    sort = { 'alphanum' },
    icons = {
        rules = false,
    },
}
