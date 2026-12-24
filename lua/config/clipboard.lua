vim.api.nvim_create_autocmd('UIEnter', {
    callback = function()
        -- Yank and paste use OS clipboard.
        vim.o.clipboard = 'unnamedplus'
    end,
})
