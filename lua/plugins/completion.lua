-- This module adds and sets up completion plugins.
--
-- Completion refers to providing a list of candidates for the current editing
-- text. Editors can select one from the candidates to complete the text without
-- needing to type it.

use {
    'https://github.com/rafamadriz/friendly-snippets',
    'https://github.com/nvim-mini/mini.icons',
    {
        src = 'https://github.com/saghen/blink.cmp',
        version = vim.version.range '1.*',
    },
}

require('mini.icons').setup()

require('blink.cmp').setup {
    keymap = {
        preset = 'enter',
        ['<Tab>'] = { 'select_next', 'snippet_forward', 'fallback' },
        ['<S-Tab>'] = { 'select_prev', 'snippet_backward', 'fallback' },
    },

    completion = {
        menu = {
            border = 'rounded',
            draw = {
                columns = {
                    { 'kind_icon' },
                    { 'label', 'label_description', gap = 1 },
                    { 'source_name' },
                },
                components = {
                    kind_icon = {
                        text = function(ctx)
                            ---@diagnostic disable-next-line: undefined-global
                            local icon = MiniIcons.get('lsp', ctx.kind)
                            return icon
                        end,
                    },
                },
            },
        },

        -- Documentation popup.
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 100,
            window = {
                border = 'rounded',
            },
        },

        -- Inline completion preview.
        ghost_text = {
            enabled = false,
        },
    },

    -- Function signature help.
    signature = {
        enabled = true,
        window = {
            border = 'rounded',
        },
    },

    -- Completion sources.
    sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
    },

    -- Fuzzy matching.
    fuzzy = {
        implementation = 'prefer_rust_with_warning',
    },
}
