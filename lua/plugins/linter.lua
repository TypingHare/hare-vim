-- This module adds and sets up linter related plugins.

use { 'https://github.com/mfussenegger/nvim-lint' }

local lint = require 'lint'

lint.linters_by_ft = require('utils.lang').collect_linters_by_ft()

-- Run linters after saving a file.
vim.api.nvim_create_autocmd('BufWritePost', {
    callback = function()
        lint.try_lint()
    end,
})
