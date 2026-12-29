-- This module adds and sets up plugins related to vertical ruler.

use { 'https://github.com/m4xshen/smartcolumn.nvim' }

local disabled = {
    '', -- Buffers without a filetype
    'help', -- Help pages
    'text', -- Plain text
    'qf', -- Quickfix and location lists
    'checkhealth', -- Health checks
    'noice', -- Messages and notifications
    'notify', -- nvim-notify
    'man', -- Manual pages
    'gitcommit', -- Git commit messages
    'gitrebase', -- Git rebase
    'toggleterm', -- ToggleTerm terminals
}
local columns = {}
for _, lang in ipairs(require('utils.lang').enabled_langs) do
    if vim.tbl_isempty(lang.ruler.columns) then
        vim.list_extend(disabled, lang.filetypes)
    else
        for _, ft in ipairs(lang.filetypes) do
            columns[ft] = lang.ruler.columns
        end
    end
end

require('smartcolumn').setup {
    disabled_filetypes = disabled,
    custom_colorcolumn = columns,
}
