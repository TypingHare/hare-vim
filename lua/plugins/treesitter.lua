use {
    'https://github.com/nvim-treesitter/nvim-treesitter-textobjects',
    'https://github.com/nvim-treesitter/nvim-treesitter',
}

local treesitter = require 'nvim-treesitter'
local Lang = require 'utils.lang'
local parsers = Lang.collect_treesitter_parsers()
treesitter.install(parsers)

-- Use the Bash parser for both shell filetypes in the language registry.
vim.treesitter.language.register('bash', { 'sh', 'zsh' })
vim.treesitter.language.register('css', { 'scss', 'less' })

-- Enable Tree-sitter highlighting when a parser is available.
vim.api.nvim_create_autocmd('FileType', {
    callback = function(ev)
        local lang = Lang.get_by_filetype(ev.match)
        local ts = lang and lang.treesitter
        if ts and (ts.enabled == false or ts.highlight_enabled == false) then
            vim.treesitter.stop(ev.buf)
            return
        end
        pcall(vim.treesitter.start, ev.buf)
    end,
})

require('nvim-treesitter-textobjects').setup {
    select = {
        lookahead = true,
        selection_modes = {
            ['@function.outer'] = 'V',
            ['@function.inner'] = 'V',
        },
    },
}

local select = require 'nvim-treesitter-textobjects.select'

vim.keymap.set({ 'x', 'o' }, 'af', function()
    select.select_textobject('@function.outer', 'textobjects')
end, { desc = 'Around function' })

vim.keymap.set({ 'x', 'o' }, 'if', function()
    select.select_textobject('@function.inner', 'textobjects')
end, { desc = 'Inside function' })
