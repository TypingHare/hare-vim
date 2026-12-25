use { 'https://github.com/stevearc/conform.nvim' }

local conform = require 'conform'

conform.setup {
    formatters_by_ft = {
        lua = { 'stylua' },
        go = { 'gofumpt' },
        markdown = { 'prettier' },
    },

    format_on_save = {
        timeout_ms = 3000,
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
