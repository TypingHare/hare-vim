use {
    'https://github.com/ray-x/guihua.lua',
    'https://github.com/ray-x/go.nvim',
}

require('go').setup {
    lsp_inlay_hints = {
        lsp_cfg = false,
        textobjects = false,
        enable = false,
    },
}

vim.lsp.enable { 'gopls' }
