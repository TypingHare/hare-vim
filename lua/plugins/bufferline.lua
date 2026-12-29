-- This module adds and sets up bufferline plugins.
--
-- Bufferline refers to dedicated line, usually displayed on the top of the
-- editor, that contains a sequence of Neovim buffers as tabs.

use { 'https://github.com/akinsho/bufferline.nvim' }

require('bufferline').setup {
    options = {
        mode = 'buffers',
        diagnostics = 'nvim_lsp',
        -- "E" stands for error and "W" stands for warning. If a buffer has
        -- warnings but no errors.
        diagnostics_indicator = function(count, level, _, _)
            local icon = level:match 'error' and 'E' or 'W'
            return ' ' .. icon .. count
        end,
        -- Do not show close icons because buffers should be closed using
        -- keyboard, not mouse.
        show_buffer_close_icons = false,
        show_close_icon = false,
        -- Adjust left margin reserved for NvimTree.
        offsets = {
            {
                filetype = 'NvimTree',
                text = 'File Explorer',
                text_align = 'center',
                separator = true,
            },
        },
        -- Disable the visual indicator for the current active buffer.
        indicator = {
            style = 'none',
        },
    },
}

-- Select the next buffer in cycle.
vim.keymap.set(
    'n',
    '<Tab>',
    ':BufferLineCycleNext<CR>',
    { desc = 'Next Buffer', silent = true }
)

-- Select the previous buffer in cycle.
vim.keymap.set(
    'n',
    '<S-Tab>',
    ':BufferLineCyclePrev<CR>',
    { desc = 'Previous Buffer', silent = true }
)

-- Save all buffers.
vim.keymap.set(
    'n',
    '<leader>bs',
    ':wa<CR>',
    { desc = 'Save All Buffers', silent = true }
)

-- Save all buffers and close all other buffers.
vim.keymap.set('n', '<leader>bo', function()
    vim.cmd 'wa'
    vim.cmd 'BufferLineCloseOthers'
end, { desc = 'Close Other Buffers', silent = true })

-- Save and close the current buffer; select the previous buffer in cycle if
-- it exists.
vim.keymap.set('n', '<leader>bd', function()
    local buf = vim.api.nvim_get_current_buf()
    local name = vim.api.nvim_buf_get_name(buf)

    -- Save modified, writable files.
    if vim.bo.modified and name ~= '' and not vim.bo.readonly then
        vim.cmd 'write'
    end

    -- Ask before discarding unsaved changes.
    if vim.bo.modified then
        vim.cmd('confirm bdelete ' .. buf)
        return
    end

    -- Select the previous buffer in cycle if it exists.
    require('bufferline.commands').cycle(-1)

    -- Delete the original buffer.
    vim.cmd('bdelete ' .. buf)
end, { desc = 'Close Buffer', silent = true })
