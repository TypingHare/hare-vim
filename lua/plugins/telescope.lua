-- This module adds and sets up the telescope plugin and its extensions.
-- Telescope is a popular plugin for displaying lists with a fancy TUI window.

vim.api.nvim_create_autocmd('PackChanged', {
    desc = 'Build telescope-fzf-native after installation or update',
    callback = function(ev)
        local name = ev.data.spec.name
        local kind = ev.data.kind

        if
            name == 'telescope-fzf-native.nvim'
            and (kind == 'install' or kind == 'update')
        then
            local result = vim.system(
                { 'make' },
                { cwd = ev.data.path, text = true }
            )
                :wait()

            if result.code ~= 0 then
                vim.notify(result.stderr, vim.log.levels.ERROR)
            end
        end
    end,
})

use {
    'https://github.com/nvim-lua/plenary.nvim',
    'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
    'https://github.com/nvim-telescope/telescope-file-browser.nvim',
    'https://github.com/nvim-telescope/telescope.nvim',
}

require('telescope').setup {
    defaults = {
        layout_strategy = 'horizontal',
        layout_config = {
            prompt_position = 'top',
            preview_width = 0.6,
        },
        sorting_strategy = 'ascending',
        scroll_strategy = 'cycle',
    },
    pickers = {
        find_files = {
            hidden = true,
        },
        oldfiles = {
            hidden = true,
        },
    },
}

require('telescope').load_extension 'fzf'
require('telescope').load_extension 'file_browser'

-- Find files in the project scope.
vim.keymap.set(
    'n',
    '<leader>ff',
    ':Telescope find_files<CR>',
    { desc = 'Find Files', silent = true }
)

-- Find buffers.
vim.keymap.set(
    'n',
    '<leader>fb',
    ':Telescope buffers<CR>',
    { desc = 'Find Buffers', silent = true }
)

-- Find old files in the project scope. Old files refer to the files that were
-- opened and recorded before by Neovim.
vim.keymap.set('n', '<leader>fo', function()
    local cwd = vim.fn.getcwd()
    local make_entry =
        require('telescope.make_entry').gen_from_file { cwd = cwd }
    require('telescope.builtin').oldfiles {
        cwd_only = true,
        entry_maker = function(path)
            if vim.fs.normalize(path) == cwd or path == '.' then
                return nil
            end
            return make_entry(path)
        end,
    }
end, { desc = 'Find Old Files', silent = true })

-- Find files that have the same extension as the file in the current buffer.
vim.keymap.set('n', '<leader>ft', function()
    local ext = vim.fn.expand '%:e'
    require('telescope.builtin').find_files {
        find_command = { 'fd', '--type', 'f', '--extension', ext },
        prompt_title = 'Files with extension: ' .. ext,
    }
end, { desc = 'Find Files with Same Extension', silent = true })

-- Find files by matching specific content.
vim.keymap.set(
    'n',
    '<leader>fg',
    ':Telescope live_grep<CR>',
    { desc = 'Live Grep', silent = true }
)

-- Go to the definition under the cursor.
vim.keymap.set(
    'n',
    'gd',
    require('telescope.builtin').lsp_definitions,
    { desc = 'Go to definition', silent = true }
)

-- List references under the cursor.
vim.keymap.set('n', 'grr', require('telescope.builtin').lsp_references, {
    desc = 'List references',
    silent = true,
})

-- List implementations under the cursor.
vim.keymap.set('n', 'gri', require('telescope.builtin').lsp_implementations, {
    desc = 'List implementations',
    silent = true,
})

-- Go to type definition under the cursor.
vim.keymap.set('n', 'grd', require('telescope.builtin').lsp_type_definitions, {
    desc = 'Go to type definition',
    silent = true,
})

-- List all symbols in the current buffer.
vim.keymap.set('n', 'gO', require('telescope.builtin').lsp_document_symbols, {
    desc = 'List symbols',
    silent = true,
})
