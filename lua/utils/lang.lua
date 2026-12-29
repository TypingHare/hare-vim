-- This module manages the language registry and the list of enabled languages.
-- For each enabled language, it sets up FileType callbacks and collects
-- parser, tool, formatter, and linter settings for plugins.

local M = {
    --- All language definitions keyed by name, including disabled languages.
    ---@type table<string, hare.lang>
    registered_langs = {},

    --- Language definitions in the order they were enabled.
    ---@type hare.lang[]
    enabled_langs = {},
}

--- Settings shared by a language's Neovim filetypes.
---@class hare.lang
---@field name string Key in enabled_langs.
---@field filetypes string[] Matching Neovim filetypes.
---@field import_fn? fun() Runs on the first matching FileType event.
---@field init_fn? fun() Runs after all selected languages are enabled.
---@field indent hare.lang.indent Buffer indentation.
---@field ruler hare.lang.ruler SmartColumn guides.
---@field treesitter hare.lang.treesitter Parsers and highlighting.
---@field lsp hare.lang.lsp? Language servers for Mason to install.
---@field formatter hare.lang.formatter? Conform formatters.
---@field linter hare.lang.linter? Linters to run after saving.
---@field debugger hare.lang.debugger? Debug adapters for Mason to install.

--- Indentation options applied to each matching buffer on FileType.
---@class hare.lang.indent
---@field type 'space' | 'tab' Use 'space' to enable 'expandtab'.
---@field width integer Tab and Backspace step ('softtabstop').
---@field display_width integer Tab width ('tabstop').
---@field shift_width integer Indent width ('shiftwidth').

--- SmartColumn settings shared by all filetypes of a language.
---@class hare.lang.ruler
---@field columns integer[] Guide positions. An empty list disables guides.

--- Tree-sitter parser installation and highlighting are configured separately.
---@class hare.lang.treesitter
---@field names string[] Parsers to install.
---@field enabled? boolean Enable parser installation and highlighting.
---@field highlight_enabled? boolean Enable syntax highlighting.

--- Mason installation settings for servers enabled in the language module.
---@class hare.lang.lsp
---@field names string[] Server names.
---@field mason_names? string[] Mason package names overriding names.
---@field enabled? boolean Install servers via Mason.

--- Conform runs the configured formatters in the order listed.
---@class hare.lang.formatter
---@field names string[] Conform IDs in execution order.
---@field mason_names? string[] Mason package names overriding names.
---@field enabled? boolean Install and register formatters.
---@field filetypes? string[] Override filetypes for formatting only.

--- nvim-lint runs these linters for each filetype of the language.
---@class hare.lang.linter
---@field names string[] nvim-lint IDs.
---@field mason_names? string[] Mason package names overriding names.
---@field enabled? boolean Install and register linters.

--- Mason installation settings for debug adapters.
---@class hare.lang.debugger
---@field names string[] Debug adapter names.
---@field mason_names? string[] Mason package names overriding names.
---@field enabled? boolean Install adapters via Mason.

--- Registers a language.
---
--- @param lang hare.lang
function M.register(lang)
    M.registered_langs[lang.name] = lang
end

--- Enables a language.
---
--- @param name string
function M.enable(name)
    ---@type hare.lang
    local lang = M.registered_langs[name]
    if lang == nil then
        return
    end

    if vim.tbl_contains(M.enabled_langs, lang) then
        return
    end

    table.insert(M.enabled_langs, lang)
    vim.api.nvim_create_autocmd('FileType', {
        pattern = lang.filetypes,
        callback = function(ev)
            local indent = lang.indent
            local buf = vim.bo[ev.buf]
            buf.expandtab = indent.type == 'space'
            buf.softtabstop = indent.width
            buf.tabstop = indent.display_width
            buf.shiftwidth = indent.shift_width
        end,
    })
    if lang.import_fn then
        vim.api.nvim_create_autocmd('FileType', {
            pattern = lang.filetypes,
            once = true,
            callback = lang.import_fn,
        })
    end
end

--- Gets a lang instance by filetype.
---
--- @return hare.lang?
function M.get_by_filetype(filetype)
    for _, lang in pairs(M.enabled_langs) do
        if vim.tbl_contains(lang.filetypes, filetype) then
            return lang
        end
    end
    return nil
end

--- Collects treesitter parsers.
---
--- @return string[]
function M.collect_treesitter_parsers()
    local names = {}

    for _, lang in pairs(M.enabled_langs) do
        if lang.treesitter and lang.treesitter.enabled ~= false then
            names = vim.list_extend(names, lang.treesitter.names)
        end
    end

    return names
end

--- Collects Mason tool names needed to be installed.
---
--- @return string[]
function M.collect_mason_tool_names()
    local names, seen = {}, {}
    for _, lang in ipairs(M.enabled_langs) do
        for _, key in ipairs { 'lsp', 'formatter', 'linter', 'debugger' } do
            local tool = lang[key]
            if tool and tool.enabled ~= false then
                for _, name in ipairs(tool.mason_names or tool.names) do
                    if not seen[name] then
                        seen[name] = true
                        table.insert(names, name)
                    end
                end
            end
        end
    end

    return names
end

--- Collects formatters from enabled languages and populates a table mapping
--- filetypes to a list of formatters.
---
--- @return table<string, string[]>
function M.collect_formatters_by_types()
    local formatter_by_types = {}

    for _, lang in pairs(M.enabled_langs) do
        if lang.formatter and lang.formatter.enabled ~= false then
            if lang.formatter.filetypes ~= nil then
                for _, filetype in pairs(lang.formatter.filetypes) do
                    formatter_by_types[filetype] = lang.formatter.names
                end
            else
                for _, filetype in pairs(lang.filetypes) do
                    formatter_by_types[filetype] = lang.formatter.names
                end
            end
        end
    end

    return formatter_by_types
end

--- Collects linters from enabled languages and populates a table mapping
--- filetypes to a list of linters.
---
--- @return table<string, string[]>
function M.collect_linters_by_ft()
    local linters_by_ft = {}

    for _, lang in pairs(M.enabled_langs) do
        if lang.linter and lang.linter.enabled ~= false then
            for _, filetype in pairs(lang.filetypes) do
                linters_by_ft[filetype] = lang.linter.names
            end
        end
    end

    return linters_by_ft
end

local state_dir = vim.fs.joinpath(vim.fn.stdpath 'state', 'hare')
local enabled_langs_file = vim.fs.joinpath(state_dir, 'enabled_langs')

--- Checks if `~/.local/state/<app_name>/hare/enabled_langs` exists. If it
--- does not exist, create one with the default enabled languages; do nothing
--- otherwise.
---
--- @param default_enabled_langs string[]
--- @return boolean - true if file is created; false otherwise
function M.ensure_enabled_langs_file(default_enabled_langs)
    local data = table.concat(default_enabled_langs, '\n')
    if #default_enabled_langs > 0 then
        data = data .. '\n'
    end

    vim.fn.mkdir(state_dir, 'p')
    -- Exclusive creation prevents simultaneous startups from overwriting it.
    local fd, err, code = vim.uv.fs_open(enabled_langs_file, 'wx', 420) -- 0644
    if code == 'EEXIST' then
        return false
    end
    assert(fd, err)

    local written, write_err = vim.uv.fs_write(fd, data, 0)
    local closed, close_err = vim.uv.fs_close(fd)
    if written ~= #data or not closed then
        vim.uv.fs_unlink(enabled_langs_file)
        error(
            write_err
                or close_err
                or 'Incomplete write to ' .. enabled_langs_file
        )
    end
    return true
end

--- Opens `~/.local/state/<app_name>/hare/enabled_langs` and returns all the
--- languages (each line is a language name) in it.
---
--- @return string[]
function M.get_enabled_langs_from_file()
    local langs = {}
    for _, line in ipairs(vim.fn.readfile(enabled_langs_file)) do
        local name = vim.trim(line)
        if name ~= '' then
            table.insert(langs, name)
        end
    end
    return langs
end

return M
