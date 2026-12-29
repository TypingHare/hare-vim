use {
    'https://github.com/ray-x/guihua.lua',
    'https://github.com/ray-x/go.nvim',
}

require('go').setup {
    lsp_cfg = false,
    textobjects = false,
    lsp_inlay_hints = {
        enable = false,
    },
}

local go_lang = require('utils.lang').get_by_filetype 'go'
if go_lang ~= nil and not vim.tbl_isempty(go_lang.ruler.columns) then
    require('conform').formatters.golines = {
        prepend_args = {
            '--base-formatter=gofumpt',
            '--max-len=' .. tostring(go_lang.ruler.columns[1]),
        },
    }
end

vim.lsp.enable 'gopls'
