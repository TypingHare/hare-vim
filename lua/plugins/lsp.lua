-- This module adds and sets up LSP related plugins.

use { 'https://github.com/neovim/nvim-lspconfig' }

vim.lsp.config('lua_ls', {
    settings = {
        Lua = {
            runtime = {
                version = 'LuaJIT',
            },
            diagnostics = {
                globals = { 'vim' },
            },
            workspace = {
                library = {
                    vim.env.VIMRUNTIME,
                    vim.fn.stdpath 'data'
                        .. '/site/pack/core/opt/nvim-tree.lua/lua',
                },
            },
        },
    },
})

vim.lsp.enable 'lua_ls'
