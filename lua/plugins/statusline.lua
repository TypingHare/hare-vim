use {
    'https://github.com/nvim-lualine/lualine.nvim',
}

vim.o.statusline = ' '

require('lualine').setup {
    options = {
        theme = 'auto',
        globalstatus = true,
    },
    sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch' },
        lualine_c = { 'filename' },
        lualine_x = { 'filetype' },
        lualine_y = { 'location' },
        lualine_z = {
            function()
                return os.date '%b %d | %H:%M'
            end,
        },
    },
}
