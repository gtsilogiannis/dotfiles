-- gtsilos: UI colors from the wallpaper (lua/palette.lua, written by matugen),
-- syntax colors fixed to Catppuccin Mocha, the same as kitty and Zed.

-- Used until matugen has written lua/palette.lua once.
local fallback = {
    mode = "dark",
    surface = "#1e1e2e",
    surface_container_lowest = "#11111b",
    surface_container_low = "#181825",
    surface_container = "#242438",
    surface_container_high = "#313244",
    surface_container_highest = "#45475a",
    on_surface = "#cdd6f4",
    on_surface_variant = "#bac2de",
    outline = "#7f849c",
    outline_variant = "#45475a",
    primary = "#cba6f7",
    on_primary = "#1e1e2e",
    secondary_container = "#45475a",
    on_secondary_container = "#cdd6f4",
    tertiary = "#fab387",
    on_tertiary = "#1e1e2e",
    error = "#f38ba8",
    on_error = "#1e1e2e",
}

-- matugen rewrites the file on every wallpaper change, so never reuse the cached module.
package.loaded.palette = nil
local ok, p = pcall(require, "palette")
-- A palette written before a role was added lacks it until matugen runs again.
p = ok and vim.tbl_extend("keep", p, fallback) or fallback

local red, green, yellow = "#f38ba8", "#a6e3a1", "#f9e2af"
local blue, pink, teal = "#89b4fa", "#f5c2e7", "#94e2d5"

vim.cmd.highlight("clear")
vim.o.background = p.mode
vim.g.colors_name = "gtsilos"

local groups = {
    -- Editor. Normal has no background so kitty's own background shows through.
    Normal = { fg = p.on_surface },
    NormalNC = { link = "Normal" },
    NormalFloat = { fg = p.on_surface, bg = p.surface_container },
    FloatBorder = { fg = p.outline_variant, bg = p.surface_container },
    FloatTitle = { fg = p.primary, bg = p.surface_container, bold = true },
    CursorLine = { bg = p.surface_container_low },
    CursorColumn = { link = "CursorLine" },
    ColorColumn = { bg = p.surface_container_low },
    LineNr = { fg = p.outline },
    CursorLineNr = { fg = p.primary, bold = true },
    SignColumn = {},
    FoldColumn = { fg = p.outline },
    Folded = { fg = p.on_surface_variant, bg = p.surface_container_low },
    Visual = { bg = p.secondary_container },
    Search = { fg = p.on_secondary_container, bg = p.secondary_container },
    CurSearch = { fg = p.on_primary, bg = p.primary },
    IncSearch = { link = "CurSearch" },
    Substitute = { link = "CurSearch" },
    MatchParen = { fg = p.primary, bold = true, underline = true },
    NonText = { fg = p.outline_variant },
    Whitespace = { fg = p.outline_variant },
    EndOfBuffer = { fg = p.outline_variant },
    WinSeparator = { fg = p.outline_variant },
    Directory = { fg = p.primary },
    Title = { fg = p.primary, bold = true },
    Conceal = { fg = p.outline },
    QuickFixLine = { bg = p.secondary_container },

    Pmenu = { fg = p.on_surface, bg = p.surface_container },
    PmenuSel = { fg = p.on_secondary_container, bg = p.secondary_container, bold = true },
    PmenuSbar = { bg = p.surface_container_high },
    PmenuThumb = { bg = p.outline },
    PmenuMatch = { fg = p.primary, bold = true },

    StatusLine = { fg = p.on_surface, bg = p.surface_container },
    StatusLineNC = { fg = p.on_surface_variant, bg = p.surface_container_low },
    TabLine = { fg = p.on_surface_variant, bg = p.surface_container },
    TabLineSel = { fg = p.on_secondary_container, bg = p.secondary_container, bold = true },
    TabLineFill = {},
    StatusLineModeNormal = { fg = p.on_primary, bg = p.primary, bold = true },
    StatusLineModeInsert = { fg = p.on_tertiary, bg = p.tertiary, bold = true },
    StatusLineModeVisual = { fg = p.on_secondary_container, bg = p.secondary_container, bold = true },
    StatusLineModeReplace = { fg = p.on_error, bg = p.error, bold = true },
    StatusLineModeCommand = { fg = p.on_surface, bg = p.surface_container_highest, bold = true },
    StatusLineModeTerminal = { link = "StatusLineModeInsert" },
    StatusLineMuted = { fg = p.on_surface_variant, bg = p.surface_container },
    StatusLineAdded = { fg = green, bg = p.surface_container },
    StatusLineChanged = { fg = yellow, bg = p.surface_container },
    StatusLineRemoved = { fg = red, bg = p.surface_container },
    StatusLineError = { fg = p.error, bg = p.surface_container },
    StatusLineWarn = { fg = yellow, bg = p.surface_container },
    StatusLineInfo = { fg = blue, bg = p.surface_container },
    StatusLineHint = { fg = p.tertiary, bg = p.surface_container },
    WinBar = { fg = p.on_surface_variant },
    WinBarNC = { fg = p.outline },

    ModeMsg = { fg = p.on_surface, bold = true },
    MoreMsg = { fg = p.primary },
    Question = { fg = p.primary },
    ErrorMsg = { fg = p.error },
    WarningMsg = { fg = yellow },

    -- Syntax, with the same roles as the Zed theme.
    Comment = { fg = p.outline, italic = true },
    ["@comment.documentation"] = { fg = p.on_surface_variant, italic = true },
    Todo = { fg = p.tertiary, bold = true },
    Keyword = { fg = p.primary },
    Statement = { link = "Keyword" },
    Conditional = { link = "Keyword" },
    Repeat = { link = "Keyword" },
    Exception = { link = "Keyword" },
    StorageClass = { link = "Keyword" },
    PreProc = { fg = p.tertiary },
    String = { fg = green },
    Character = { link = "String" },
    Special = { fg = pink },
    SpecialChar = { fg = pink },
    Constant = { fg = pink },
    Number = { fg = pink },
    Boolean = { fg = pink },
    Function = { fg = blue },
    ["@constructor"] = { fg = blue },
    Type = { fg = yellow },
    ["@attribute"] = { fg = yellow },
    Operator = { fg = teal },
    Label = { fg = teal },
    ["@property"] = { fg = teal },
    ["@variable.member"] = { fg = teal },
    Identifier = { fg = p.on_surface },
    ["@variable"] = { fg = p.on_surface },
    ["@variable.parameter"] = { fg = red },
    ["@variable.builtin"] = { fg = p.tertiary, italic = true },
    ["@module"] = { fg = p.on_surface },
    Delimiter = { fg = p.on_surface_variant },
    ["@punctuation"] = { fg = p.on_surface_variant },
    ["@tag"] = { fg = blue },
    ["@tag.attribute"] = { fg = yellow },
    ["@tag.delimiter"] = { fg = p.on_surface_variant },
    ["@markup.heading"] = { fg = p.primary, bold = true },
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.link"] = { fg = blue },
    ["@markup.link.url"] = { fg = teal, underline = true },
    ["@markup.raw"] = { fg = green },

    -- Diagnostics and LSP.
    DiagnosticError = { fg = p.error },
    DiagnosticWarn = { fg = yellow },
    DiagnosticInfo = { fg = blue },
    DiagnosticHint = { fg = p.tertiary },
    DiagnosticOk = { fg = green },
    DiagnosticUnderlineError = { undercurl = true, sp = p.error },
    DiagnosticUnderlineWarn = { undercurl = true, sp = yellow },
    DiagnosticUnderlineInfo = { undercurl = true, sp = blue },
    DiagnosticUnderlineHint = { undercurl = true, sp = p.tertiary },
    LspReferenceText = { bg = p.surface_container_high },
    LspReferenceRead = { link = "LspReferenceText" },
    LspReferenceWrite = { link = "LspReferenceText" },
    LspInlayHint = { fg = p.outline, italic = true },

    -- Diffs and git signs.
    Added = { fg = green },
    Changed = { fg = yellow },
    Removed = { fg = red },
    DiffAdd = { fg = green },
    DiffChange = { fg = yellow },
    DiffDelete = { fg = red },
    DiffText = { bg = p.secondary_container },

    BlinkCmpMenuBorder = { link = "FloatBorder" },
    BlinkCmpDocBorder = { link = "FloatBorder" },
    BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },
}

for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
end

-- ANSI colors for :terminal, the Catppuccin Mocha set kitty uses.
-- stylua: ignore
local ansi = {
    "#45475a", red, green, yellow, blue, pink, teal, "#bac2de",
    "#585b70", red, green, yellow, blue, pink, teal, "#a6adc8",
}
for i, color in ipairs(ansi) do
    vim.g["terminal_color_" .. (i - 1)] = color
end
