use { 'https://codeberg.org/lifepillar/pgsql.vim.git' }

vim.g.sql_type_default = 'pgsql'

vim.lsp.config('sqls', {
    root_markers = { 'pom.xml', '.git' },
})

vim.lsp.enable 'sqls'
