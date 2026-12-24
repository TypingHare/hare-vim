use { 'https://github.com/lukas-reineke/indent-blankline.nvim' }

require('ibl').setup {
    indent = {
        char = '▏',
        tab_char = '▏',
    },
    scope = { enabled = false },
}
