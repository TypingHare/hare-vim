-- Case-insensitive searching unless \C or one or more capital letters in the
-- search term.
vim.o.ignorecase = true
vim.o.smartcase = true

-- Add the "nohlsearch" package to automatically disable search highlighting
-- after 'updatetime' and when going to insert mode.
vim.cmd 'packadd! nohlsearch'
