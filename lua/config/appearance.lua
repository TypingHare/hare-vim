-- This module configures the appearance of Neovim.

-- Disable Netrw (short for network-oriented reading, writing, and browsing). It
-- is the default file explorer plugin for Neovim. Since it is quite limited, we
-- replace it with nvim-tree.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Show line numbers in the status column.
vim.o.number = true

-- Line numbers are relative to where the cursor is.
vim.o.relativenumber = true

-- Show <tab> and trailing spaces. Trailing spaces are displayed as a grey dash.
vim.o.list = true

-- Keep a list 8 lines above and below the cursor.
vim.o.scrolloff = 8

-- Eable signcolumn.
vim.opt.signcolumn = 'yes'

-- Set up statuscolumn.
vim.o.statuscolumn =
    '%s%=%{v:virtnum == 0 ? (v:relnum ? v:relnum : v:lnum) : \'\'}   '

-- Remove `~` in the statuscolumn for empty lines.
vim.opt.fillchars = 'eob: '

-- Highlight the line where the cursor is on.
vim.o.cursorline = true

-- Set highlights for cursors of different modes.
vim.opt.guicursor = {
    'n:block-CursorNormal',
    'i:ver25-CursorInsert',
    'v:block-CursorVisual',
    'V:block-CursorVisual',
    'c:block-CursorCommand',
    't:block-CursorTerminal',
}
vim.api.nvim_create_autocmd('ColorScheme', {
    desc = 'Apply custom highlights after loading a colorscheme',
    callback = function()
        local hl = vim.api.nvim_set_hl

        -- Cursor colors.
        hl(0, 'CursorNormal', { fg = '#cdd6f4', bg = '#FF7D00' })
        hl(0, 'CursorInsert', { fg = '#cdd6f4', bg = '#01BEFE' })
        hl(0, 'CursorVisual', { fg = '#cdd6f4', bg = '#ADFF02' })
        hl(0, 'CursorCommand', { fg = '#cdd6f4', bg = '#FF006D' })
        hl(0, 'CursorTerminal', { fg = '#cdd6f4', bg = '#8F00FF' })

        -- Visual selection.
        hl(0, 'Visual', { bg = '#495057' })

        -- Cursor line.
        hl(0, 'CursorLine', { bg = '#24273a' })

        -- Line numbers.
        hl(0, 'LineNr', { fg = '#6c7086' })
        hl(0, 'CursorLineNr', { fg = '#ffcc66', bold = true })
    end,
})

-- Whether uses spaces to expand <Tab>s.
vim.o.expandtab = true

-- When expanding <Tab>s, the number of spaces for one <Tab>.
vim.o.softtabstop = 4

-- When not expanding <Tab>s, the display width of one <Tab>.
vim.o.tabstop = 4

-- When expanding <Tab>s, the width of shifting lines.
vim.o.shiftwidth = 4

-- Highlight when yanking text.
vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking text',
    callback = function()
        vim.hl.hl_op()
    end,
})
