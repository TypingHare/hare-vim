-- This module adds and sets up NvimTree, a popular file explorer plugin for
-- Neovim.

use {
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/nvim-tree/nvim-tree.lua',
}

---@type nvim_tree.config
local config = {
    sort = {
        sorter = 'case_sensitive',
    },
    filters = {
        dotfiles = true,
    },
    view = {
        width = {
            min = 32,
            max = 64,
            padding = 1,
        },
    },
    renderer = {
        special_files = {},
        icons = {
            git_placement = 'right_align',
            padding = {
                icon = ' ',
            },
            glyphs = {
                git = {
                    unstaged = 'M',
                    staged = 'A',
                    unmerged = 'U',
                    renamed = 'R',
                    untracked = '+',
                    deleted = '−',
                },
            },
        },
    },
    on_attach = function(bufnr)
        local api = require 'nvim-tree.api'

        -- Preserve default keymaps.
        api.map.on_attach.default(bufnr)

        local function map(key, action, desc)
            vim.keymap.set('n', key, action, {
                buffer = bufnr,
                silent = true,
                nowait = true,
                desc = desc,
            })
        end

        map('h', api.node.navigate.parent_close, 'Collapse directory')
        map('l', '<C-w>l', 'Move to right window')
    end,
}

require('nvim-tree').setup(config)

vim.keymap.set(
    'n',
    '<leader>n',
    '<cmd>NvimTreeOpen<CR>',
    { desc = 'Open File Explorer' }
)
