vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'go', 'gomod', 'gowork', 'gosum' },
    once = true,
    callback = function()
        require 'lang.go'
    end,
})
