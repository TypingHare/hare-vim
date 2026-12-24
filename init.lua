-- Speed up startup time by caching Lua modules. It makes `require()` for Lua
-- modules faster by caching the results of parsing/compiling Lua files.
vim.loader.enable()

-- On performing an operation that would fail due to unsaved changes in the
-- buffer (e.g., `:q`), raise a dialog that asks if you wish to perform the
-- operation.
vim.o.confirm = true

-- Adds packs without needing users to confirm.
function _G.use(names)
    vim.pack.add(names, { confirm = false })
end

require 'config.appearance'
require 'config.clipboard'
require 'config.keymap'
require 'config.search'
require 'config.lang'
require 'config.plugin'
