-- continue comments on <CR> and o/O
vim.opt_local.formatoptions:append("ro")

-- 'comments' follows the injected language under the cursor, taken from that language's ftplugin
local default = vim.api.nvim_get_option_info2("comments", {}).default

---@return string? comments set by the ftplugin of `lang`, nil if it sets none
local function comments_for(lang)
    local ft = vim.treesitter.language.get_filetypes(lang)[1]
    local value = ft and vim.filetype.get_option(ft, "comments")
    if type(value) == "string" and value ~= default then return value end
end

local buf = vim.api.nvim_get_current_buf()
local group = vim.api.nvim_create_augroup("NixInjectedComments", { clear = false })
vim.api.nvim_clear_autocmds({ group = group, buffer = buf })
vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
    group = group,
    buffer = buf,
    callback = function()
        local parser = vim.treesitter.get_parser(buf, "nix", { error = false })
        if not parser then return end
        local cur = vim.api.nvim_win_get_cursor(0)
        ---@type vim.treesitter.LanguageTree?
        local tree = parser:language_for_range({ cur[1] - 1, cur[2], cur[1] - 1, cur[2] })
        -- climb past injections without own 'comments', e.g. `comment` inside lua
        local value
        while tree and not value do
            value = comments_for(tree:lang())
            tree = tree:parent()
        end
        vim.bo[buf].comments = value or ":#"
    end,
})
