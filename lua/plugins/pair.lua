-- This module adds and sets up plugins for pairing text objects in coding.
-- A typical example is when you type `(`, the `)` appends automatically after
-- the cursor.

use {
    'https://github.com/windwp/nvim-autopairs',
    'https://github.com/HiPhish/rainbow-delimiters.nvim'
}

vim.api.nvim_create_autocmd('InsertEnter', {
    once = true,
    callback = function()
        require('nvim-autopairs').setup {
            check_ts = true,
        }
    end
})

require('rainbow-delimiters')
