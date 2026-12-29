-- This module adds and sets up plugins related to terminal.

use { 'https://github.com/akinsho/toggleterm.nvim' }

local terminal = require 'toggleterm.terminal'

-- The window being focused on before switching to the terminal.
local previous_win

--- Hides the bottom terminal and restores focus to the previous window.
local function hide_bottom_terminal()
    local term = terminal.get(1)
    if not term or term.window ~= vim.api.nvim_get_current_win() then
        return
    end

    term:close()

    if previous_win and vim.api.nvim_win_is_valid(previous_win) then
        vim.api.nvim_set_current_win(previous_win)
    end
end

require('toggleterm').setup {
    -- Toggle terminal buffers' statuscolumn should be empty.
    on_open = function(term)
        vim.wo.statuscolumn = ''
        vim.wo.number = false
        vim.wo.relativenumber = false
        vim.wo.signcolumn = 'no'
        vim.wo.foldcolumn = '0'

        vim.keymap.set('n', '<leader>th', hide_bottom_terminal, {
            buffer = term.buf,
            desc = 'Hide bottom terminal',
        })
    end,
}

--- Creates a bottom terminal with ID 1.
---
--- The terminal window automatically closes on exit. If the terminal window is
--- focused on exit, then it would focus on the previous window if it still
--- exists.
local function create_bottom_terminal()
    return terminal.Terminal:new {
        id = 1,
        direction = 'horizontal',
        close_on_exit = true,
        on_exit = function(self)
            local win = previous_win
            if self.window ~= vim.api.nvim_get_current_win() then
                return
            end

            -- After the terminal window is closed and if the previous window
            -- still exists, we focus on it.
            vim.schedule(function()
                if win and vim.api.nvim_win_is_valid(win) then
                    vim.api.nvim_set_current_win(win)
                end
            end)
        end,
    }
end

--- Focuses on the bottom terminal.
local function focus_bottom_terminal()
    local term = terminal.get(1) or create_bottom_terminal()
    local current_win = vim.api.nvim_get_current_win()
    if current_win ~= term.window then
        previous_win = current_win
    end

    if term:is_open() then
        term:focus()
    else
        term:open(16)
    end

    vim.cmd.startinsert()
end

vim.api.nvim_create_autocmd('TermOpen', {
    callback = function(ev)
        vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], {
            buffer = ev.buf,
            desc = 'Exit terminal mode',
        })
    end,
})

vim.keymap.set('n', '<leader>tb', focus_bottom_terminal, {
    desc = 'Focus bottom terminal',
})
