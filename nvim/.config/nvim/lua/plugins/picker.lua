-- Fuzzy finder for files, text, buffers, help, LSP results and diagnostics.

vim.pack.add({
    { src = "https://github.com/ibhagwan/fzf-lua" },
})

local fzf = require("fzf-lua")

fzf.setup({
    -- Take the fzf colors from the colorscheme instead of the terminal palette.
    fzf_colors = true,
    oldfiles = { include_current_session = true },
    -- Also used for code actions and other vim.ui.select menus.
    ui_select = {},
})

-- The colorscheme clears every highlight on reload, the fzf-lua links included.
vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("picker", { clear = true }),
    desc = "Restore fzf-lua highlights",
    callback = function()
        fzf.setup_highlights()
    end,
})

local map = vim.keymap.set

map("n", "<leader>ff", fzf.files, { desc = "Find files" })
map("n", "<leader>fg", fzf.live_grep, { desc = "Grep in project" })
map("n", "<leader>fw", fzf.grep_cword, { desc = "Grep word under cursor" })
map("n", "<leader>fb", fzf.buffers, { desc = "Open buffers" })
map("n", "<leader>fo", fzf.oldfiles, { desc = "Recent files" })
map("n", "<leader>fh", fzf.helptags, { desc = "Help pages" })
map("n", "<leader>fk", fzf.keymaps, { desc = "Keymaps" })
map("n", "<leader>fs", fzf.lsp_document_symbols, { desc = "Symbols in file" })
map("n", "<leader>fS", fzf.lsp_live_workspace_symbols, { desc = "Symbols in project" })
map("n", "<leader>fr", fzf.lsp_references, { desc = "References" })
map("n", "<leader>fd", fzf.diagnostics_document, { desc = "Diagnostics in file" })
map("n", "<leader>fD", fzf.diagnostics_workspace, { desc = "Diagnostics in project" })
map("n", "<leader>f.", fzf.resume, { desc = "Resume last search" })
