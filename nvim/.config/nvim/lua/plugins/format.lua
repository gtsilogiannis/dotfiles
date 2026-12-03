-- Formatters per filetype. Only C and Python are formatted on save, the rest on request.

vim.pack.add({
    { src = "https://github.com/stevearc/conform.nvim" },
})

local conform = require("conform")

local on_save = { c = true, python = true }

conform.setup({
    formatters_by_ft = {
        c = { "clang_format" },
        cpp = { "clang_format" },
        python = { "ruff_organize_imports", "ruff_format" },
        sh = { "shfmt" },
        bash = { "shfmt" },
        lua = { "stylua" },
    },
    -- Filetypes without a formatter above use their language server, if it can format.
    default_format_opts = { lsp_format = "fallback" },
    format_on_save = function(buf)
        if on_save[vim.bo[buf].filetype] then
            return { timeout_ms = 1000 }
        end
    end,
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
    conform.format({ async = true })
end, { desc = "Format file or selection" })
