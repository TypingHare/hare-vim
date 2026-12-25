-- This module adds and sets up plugins related to vertical ruler.

use {
    'https://github.com/m4xshen/smartcolumn.nvim',
}

require('smartcolumn').setup {
    custom_colorcolumn = function()
        local DEFAULT_WIDTH = '100'
        return tostring(DEFAULT_WIDTH)
    end,
}
