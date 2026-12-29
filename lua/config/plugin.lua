-- This module loads files in `lua/plugins`.

-- Appearance.
require 'plugins.explorer'
require 'plugins.statusline'
require 'plugins.bufferline'
require 'plugins.indent_guide'
require 'plugins.vertical_ruler'

-- Treesitter, LSP, formatter, linter, and debugger.
require 'plugins.treesitter'
require 'plugins.lsp'
require 'plugins.mason'
require 'plugins.conform'
require 'plugins.linter'

-- Coding partners.
require 'plugins.completion'
require 'plugins.pair'
require 'plugins.wrapping'

-- Useful tools.
require 'plugins.git'
require 'plugins.telescope'
require 'plugins.lspsaga'
require 'plugins.terminal'
require 'plugins.qol'

-- Themes.
require 'plugins.theme'
