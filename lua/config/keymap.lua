-- By mapping <Space> to <Nop>, space is prevented from triggering any default
-- behavior before it is used as <leader>.
vim.keymap.set('', '<Space>', '<Nop>')

-- Set <Space> as the leader key.
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
