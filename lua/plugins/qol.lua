-- This module adds and sets up Quality-of-Life (QoL) plugins.

use {
    'https://github.com/folke/which-key.nvim',
    'https://github.com/MunifTanjim/nui.nvim',
    'https://github.com/rcarriga/nvim-notify',
    'https://github.com/folke/noice.nvim',
    'https://github.com/folke/flash.nvim',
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

require('notify').setup()
require('noice').setup()

-- HareVim keymap groups.
require('which-key').add {
    { '<leader>e', group = 'Editor' },
    { '<leader>f', group = 'Find' },
    { '<leader>r', group = 'Run' },
    { '<leader>b', group = 'Buffer' },
    { '<leader>g', group = 'Git' },
    { '<leader>c', group = 'Coding' },
    { '<leader>t', group = 'Terminal' },
    { '<leader>q', group = 'Quit' },
}

local flash = require 'flash'
flash.setup {}

vim.keymap.set({ 'n', 'x', 'o' }, 's', flash.jump, {
    desc = 'Flash',
})

vim.keymap.set({ 'n', 'x', 'o' }, 'S', flash.treesitter, {
    desc = 'Flash Treesitter',
})
