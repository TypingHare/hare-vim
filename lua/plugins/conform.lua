-- This module adds and sets up Conform, a popular plugin for formatting files
-- with specified formatter.

use { 'https://github.com/stevearc/conform.nvim' }

local conform = require 'conform'

conform.setup {
    formatters_by_ft = {
        lua = { 'stylua' },
        go = { 'gofumpt' },
        markdown = { 'prettier' },
    },

    format_on_save = {
        -- The formatting process is killed after 3000 milliseconds.
        timeout_ms = 3000,
        -- If no formatter is specified, use the attached LSP to format the
        -- file, if there exists.
        lsp_format = 'fallback',
    },
}

vim.keymap.set('n', '<leader>bf', function()
    conform.format {
        async = true,
        -- Use LSP formatting only when no configured formatter is available.
        lsp_format = 'fallback',
    }
end, { desc = 'Format code' })
