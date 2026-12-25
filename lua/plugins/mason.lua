-- This module adds and sets up Mason, a popular coding tool (LSP, formatter,
-- linter, debugger, etc.) installer.

use {
    'https://github.com/mason-org/mason.nvim',
    'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim',
}

require('mason').setup()

require('mason-tool-installer').setup {
    ensure_installed = {
        -- Lua
        'lua-language-server',
        'stylua',

        -- Go
        'gopls',
        'gofumpt',
        'goimports',
        'golangci-lint',
        'delve',

        -- Markdown
        'marksman',
        'prettier',
    },
}
