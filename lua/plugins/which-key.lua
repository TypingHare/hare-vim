use {
    'https://github.com/folke/which-key.nvim',
}

vim.opt.timeout = true
vim.opt.timeoutlen = 100

require('which-key').setup {
    preset = 'helix',
    delay = 0,
    sort = { 'alphanum' },
    icons = {
        rules = false,
    },
}
