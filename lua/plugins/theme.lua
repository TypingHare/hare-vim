-- This module adds and sets up themes.

use {
    'https://github.com/ribru17/bamboo.nvim',
    'https://github.com/catppuccin/nvim',
}

require('bamboo').setup {
    style = 'vulgaris',
    transparent = true,
    lualine = { transparent = true },
    highlights = {
        NvimTreeRootFolder = { fg = '#E8C88B', bold = true },
        NvimTreeFolderIcon = { fg = '#8FCBC2' },
        NvimTreeOpenedFolderIcon = { fg = '#8FCBC2' },

        NvimTreeGitStagedIcon = { fg = '#A8D98C' },
        NvimTreeGitDirtyIcon = { fg = '#F2BE76' },
        NvimTreeGitNewIcon = { fg = '#87D5CE' },
        NvimTreeGitRenamedIcon = { fg = '#A4BFF5' },
        NvimTreeGitDeletedIcon = { fg = '#F38D85' },
        NvimTreeGitMergeIcon = { fg = '#E6A4D9', bold = true },
    },
}

require('catppuccin').setup {
    flavour = 'mocha',
    transparent_background = true,
    integrations = { bufferline = true },
}

require('bamboo').load()
