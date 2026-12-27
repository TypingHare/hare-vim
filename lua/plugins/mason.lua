-- This module adds and sets up Mason, a popular coding tool (LSP, formatter,
-- linter, debugger, etc.) installer.

use {
    'https://github.com/mason-org/mason.nvim',
    'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim',
}

require('mason').setup()

require('mason-tool-installer').setup {
    ensure_installed = require('utils.lang').collect_mason_tool_names(),
}
