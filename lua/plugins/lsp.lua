-- This module adds and sets up LSP related plugins.

use { 'https://github.com/neovim/nvim-lspconfig' }

vim.keymap.set(
    'n',
    '<leader>cr',
    vim.lsp.buf.rename,
    { desc = 'Rename Identifier', silent = true }
)
