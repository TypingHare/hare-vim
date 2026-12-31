-- This module sets up available languages.
--
-- To enable a language, it is required to add the name of the language to
-- `~/.local/state/<app_name>/hare/enabled_langs`.

local Lang = require 'utils.lang'

Lang.register {
    name = 'lua',
    filetypes = { 'lua' },
    import_fn = function()
        require 'langs.lua'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = {
        columns = { 80 },
    },
    treesitter = {
        names = { 'lua' },
    },
    lsp = {
        names = { 'lua-language-server' },
    },
    formatter = {
        names = { 'stylua' },
    },
}

Lang.register {
    name = 'markdown',
    filetypes = { 'markdown' },
    import_fn = function()
        require 'langs.markdown'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    treesitter = {
        names = {
            'markdown',
            'markdown_inline',
        },
    },
    ruler = {
        columns = {},
    },
    lsp = {
        names = { 'marksman' },
    },
    formatter = {
        names = { 'prettier' },
    },
}

Lang.register {
    name = 'json',
    filetypes = { 'json', 'jsonc' },
    import_fn = function()
        require 'langs.json'
    end,
    indent = {
        type = 'space',
        width = 2,
        display_width = 2,
        shift_width = 2,
    },
    ruler = {
        columns = {},
    },
    treesitter = {
        names = { 'json' },
    },
    lsp = {
        names = { 'jsonls' },
        mason_names = { 'json-lsp' },
    },
    formatter = {
        names = { 'prettier' },
    },
}

Lang.register {
    name = 'toml',
    filetypes = { 'toml' },
    import_fn = function()
        require 'langs.toml'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = { columns = {} },
    treesitter = { names = { 'toml' } },
    lsp = { names = { 'taplo' } },
    formatter = { names = { 'taplo' } },
}

Lang.register {
    name = 'yaml',
    filetypes = { 'yaml' },
    import_fn = function()
        require 'langs.yaml'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = { columns = {} },
    treesitter = { names = { 'yaml' } },
    lsp = { names = { 'yaml-language-server' } },
    formatter = { names = { 'prettier' } },
    linter = { names = { 'yamllint' } },
}

Lang.register {
    name = 'bash',
    filetypes = { 'sh', 'zsh' },
    import_fn = function()
        require 'langs.bash'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = { columns = { 80 } },
    treesitter = { names = { 'bash' } },
    lsp = { names = { 'bash-language-server' } },
    formatter = { names = { 'shfmt' } },
    linter = { names = { 'shellcheck' } },
    debugger = { names = { 'bash-debug-adapter' } },
}

Lang.register {
    name = 'xml',
    filetypes = { 'xml' },
    import_fn = function()
        require 'langs.xml'
    end,
    indent = {
        type = 'space',
        width = 2,
        display_width = 2,
        shift_width = 2,
    },
    ruler = { columns = { 80 } },
    treesitter = { names = { 'xml' } },
    lsp = { names = { 'lemminx' } },
    formatter = { names = { 'xmlformatter' } },
}

Lang.register {
    name = 'systemd',
    filetypes = { 'systemd' },
    init_fn = function()
        -- Recognize unit files in project directories as well as system paths.
        vim.filetype.add {
            extension = {
                service = 'systemd',
                timer = 'systemd',
            },
        }
    end,
    import_fn = function()
        require 'langs.systemd'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = { columns = {} },
    treesitter = { enabled = false, names = {} },
    lsp = { names = { 'systemd-lsp' } },
    linter = { names = { 'systemdlint' } },
}

Lang.register {
    name = 'make',
    filetypes = { 'make' },
    indent = {
        type = 'tab',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = { columns = { 80 } },
    treesitter = { names = { 'make' } },
    formatter = { names = { 'bake' }, mason_names = { 'mbake' } },
    linter = { names = { 'checkmake' } },
}

Lang.register {
    name = 'sql',
    filetypes = { 'sql' },
    import_fn = function()
        require 'langs.sql'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = { columns = { 80 } },
    treesitter = { names = { 'sql' }, highlight_enabled = false },
    lsp = { names = { 'sqls' } },
    formatter = { names = { 'sqruff' } },
}

Lang.register {
    name = 'go',
    filetypes = { 'go', 'gomod', 'gowork', 'gosum' },
    import_fn = function()
        require 'langs.go'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = {
        columns = { 80 },
    },
    treesitter = {
        names = {
            'go',
            'gomod',
            'gowork',
            'gosum',
        },
    },
    lsp = {
        names = { 'gopls' },
    },
    formatter = {
        names = { 'goimports', 'golines' },
        mason_names = { 'goimports', 'golines', 'gofumpt' },
        filetypes = { 'go' },
    },
    linter = {
        names = { 'golangcilint' },
        mason_names = { 'golangci-lint' },
    },
    debugger = {
        names = { 'delve' },
    },
}

Lang.register {
    name = 'latex',
    filetypes = { 'tex', 'bib' },
    import_fn = function()
        require 'langs.latex'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = { columns = {} },
    treesitter = { names = { 'bibtex' }, highlight_enabled = false },
    lsp = { names = { 'texlab' } },
    formatter = { names = { 'latexindent' } },
}

Lang.register {
    name = 'python',
    filetypes = { 'python' },
    import_fn = function()
        require 'langs.python'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = { columns = { 80 } },
    treesitter = { names = { 'python' } },
    lsp = { names = { 'pyright' } },
    debugger = { names = { 'debugpy' } },
}

Lang.register {
    name = 'javascript',
    filetypes = { 'javascript', 'javascriptreact' },
    import_fn = function()
        require 'langs.javascript'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = { columns = { 80 } },
    treesitter = { names = { 'javascript' } },
    lsp = { names = { 'typescript-language-server', 'eslint-lsp' } },
    formatter = { names = { 'prettier' } },
    debugger = { names = { 'js-debug-adapter' } },
}

Lang.register {
    name = 'typescript',
    filetypes = { 'typescript', 'typescriptreact' },
    import_fn = function()
        require 'langs.javascript'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    ruler = { columns = { 80 } },
    treesitter = { names = { 'typescript', 'tsx' } },
    lsp = { names = { 'typescript-language-server', 'eslint-lsp' } },
    formatter = { names = { 'prettier' } },
    debugger = { names = { 'js-debug-adapter' } },
}

Lang.register {
    name = 'css',
    filetypes = { 'css', 'scss', 'less' },
    import_fn = function()
        require 'langs.css'
    end,
    indent = {
        type = 'space',
        width = 2,
        display_width = 2,
        shift_width = 2,
    },
    ruler = { columns = { 80 } },
    treesitter = { names = { 'css' } },
    lsp = { names = { 'css-lsp' } },
    formatter = { names = { 'prettier' } },
}

Lang.register {
    name = 'html',
    filetypes = { 'html' },
    import_fn = function()
        require 'langs.html'
    end,
    indent = {
        type = 'space',
        width = 2,
        display_width = 2,
        shift_width = 2,
    },
    ruler = { columns = { 80 } },
    treesitter = { names = { 'html' } },
    lsp = { names = { 'html-lsp' } },
    formatter = { names = { 'prettier' } },
}

Lang.register {
    name = 'java',
    filetypes = { 'java' },
    import_fn = function()
        require 'langs.java'
    end,
    indent = {
        type = 'space',
        width = 4,
        display_width = 4,
        shift_width = 4,
    },
    lsp = {
        names = { 'jdtls' },
    },
    ruler = {
        columns = { 100 },
    },
    treesitter = {
        names = { 'java' },
    },
}

-- These languages are enabled for a new system because they are pretty common
-- in DevOps work. Use :EnableLang and :DisableLang to change the selection
-- for the next Neovim startup.
--
local default_enabled_langs = {
    'lua',
    'markdown',
    'json',
    'toml',
    'yaml',
    'xml',
    'make',
    'bash',
    'sql',
}
local created = Lang.ensure_enabled_langs_file(default_enabled_langs)
local enabled_langs = created and default_enabled_langs
    or Lang.get_enabled_langs_from_file()
for _, lang in pairs(enabled_langs) do
    Lang.enable(lang)
end

-- Call the init functions for the enabled languages.
for _, lang in pairs(Lang.enabled_langs) do
    if lang.init_fn ~= nil then
        lang.init_fn()
    end
end
