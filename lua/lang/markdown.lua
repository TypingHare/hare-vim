use {
    'https://github.com/MeanderingProgrammer/render-markdown.nvim',
}

require('render-markdown').setup {
    render_modes = { 'c', 't' },
    heading = {
        enabled = true,
    },
    code = {
        enabled = true,
        style = 'full',
        border = 'thin',
    },
    checkbox = {
        enabled = true,
    },
    pipe_table = {
        enabled = true,
    },
}

vim.lsp.enable 'marksman'

vim.keymap.set('n', '<leader>mr', '<cmd>RenderMarkdown toggle<CR>', {
    desc = 'Toggle Markdown rendering',
    silent = true,
})
