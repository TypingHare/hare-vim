-- This module adds and sets up LSP related plugins.

use { 'https://github.com/mfussenegger/nvim-lint' }

local lint = require 'lint'

lint.linters_by_ft = {
    go = { 'golangcilint' },
}

-- Run linters after saving a file.
vim.api.nvim_create_autocmd('BufWritePost', {
    callback = function()
        lint.try_lint()
    end,
})
