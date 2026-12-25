-- This module sets up available languages.

vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'go', 'gomod', 'gowork', 'gosum' },
    once = true,
    callback = function()
        require 'lang.go'
    end,
})

-- Markdown.
vim.api.nvim_create_autocmd('FileType', {
    pattern = 'markdown',
    once = true,
    callback = function()
        require 'lang.markdown'
    end,
})
