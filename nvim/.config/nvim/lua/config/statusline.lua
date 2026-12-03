-- Statusline: mode, file, git, diagnostics, language servers and cursor position.
-- The colors are highlight groups of the gtsilos colorscheme, so they follow the wallpaper.

local M = {}

-- Keyed by the first letter of nvim_get_mode().mode. Ctrl-V and Ctrl-S are block modes.
local modes = {
    n = { "NORMAL", "Normal" },
    i = { "INSERT", "Insert" },
    v = { "VISUAL", "Visual" },
    V = { "V-LINE", "Visual" },
    ["\22"] = { "V-BLOCK", "Visual" },
    s = { "SELECT", "Visual" },
    S = { "S-LINE", "Visual" },
    ["\19"] = { "S-BLOCK", "Visual" },
    R = { "REPLACE", "Replace" },
    c = { "COMMAND", "Command" },
    r = { "PROMPT", "Command" },
    ["!"] = { "SHELL", "Command" },
    t = { "TERMINAL", "Terminal" },
}

-- Icons need a Nerd Font.
local severities = {
    { vim.diagnostic.severity.ERROR, "\u{f057} ", "StatusLineError" },
    { vim.diagnostic.severity.WARN, "\u{f071} ", "StatusLineWarn" },
    { vim.diagnostic.severity.INFO, "\u{f05a} ", "StatusLineInfo" },
    { vim.diagnostic.severity.HINT, "\u{f0335} ", "StatusLineHint" },
}

local changes = {
    { "added", "+", "StatusLineAdded" },
    { "changed", "~", "StatusLineChanged" },
    { "removed", "-", "StatusLineRemoved" },
}

local function hl(group, text)
    return "%#" .. group .. "#" .. text
end

-- File names can contain %, which the statusline would read as an item.
local function escape(text)
    return (text:gsub("%%", "%%%%"))
end

local function mode()
    local m = modes[vim.api.nvim_get_mode().mode:sub(1, 1)] or modes.n
    return m[1], "StatusLineMode" .. m[2]
end

local function file(buf)
    local name = vim.api.nvim_buf_get_name(buf)
    name = name == "" and "[No Name]" or vim.fn.fnamemodify(name, ":~:.")
    local flags = ""
    if vim.bo[buf].modified then
        flags = flags .. " \u{25cf}"
    end
    if vim.bo[buf].readonly or not vim.bo[buf].modifiable then
        flags = flags .. " \u{f023}"
    end
    return hl("StatusLine", " " .. escape(name) .. flags .. " ")
end

-- gitsigns sets these buffer variables when the file is in a repository.
local function git(buf)
    local head = vim.b[buf].gitsigns_head
    if not head or head == "" then
        return ""
    end
    local out = hl("StatusLineMuted", "\u{f418} " .. escape(head))
    local status = vim.b[buf].gitsigns_status_dict or {}
    for _, part in ipairs(changes) do
        local count = status[part[1]] or 0
        if count > 0 then
            out = out .. hl(part[3], " " .. part[2] .. count)
        end
    end
    return out .. " "
end

local function diagnostics(buf)
    local counts = vim.diagnostic.count(buf)
    local out = ""
    for _, s in ipairs(severities) do
        local count = counts[s[1]] or 0
        if count > 0 then
            out = out .. hl(s[3], " " .. s[2] .. count)
        end
    end
    return out == "" and "" or out .. " "
end

local function servers(buf)
    local names = {}
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
        table.insert(names, client.name)
    end
    return #names == 0 and "" or hl("StatusLineMuted", " " .. table.concat(names, ", ") .. " ")
end

function M.render()
    -- With a global statusline this is the window that has focus.
    local buf = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
    local name, group = mode()
    return table.concat({
        hl(group, " " .. name .. " "),
        file(buf),
        git(buf),
        hl("StatusLine", "%<%="),
        diagnostics(buf),
        servers(buf),
        hl(group, " %l:%v "),
    })
end

vim.o.statusline = "%!v:lua.require'config.statusline'.render()"
vim.o.showmode = false

-- Redraw for changes that do not move the cursor.
vim.api.nvim_create_autocmd({ "ModeChanged", "DiagnosticChanged", "LspAttach", "LspDetach" }, {
    group = vim.api.nvim_create_augroup("statusline", { clear = true }),
    desc = "Redraw the statusline",
    command = "redrawstatus",
})
vim.api.nvim_create_autocmd("User", {
    group = "statusline",
    pattern = "GitSignsUpdate",
    desc = "Redraw the statusline after a git change",
    command = "redrawstatus",
})

return M
