-- which-key: after a prefix key, a popup lists the keys that can follow.
-- It also lists marks on ' and ` and registers on ".

vim.pack.add({
    { src = "https://github.com/folke/which-key.nvim" },
})

local wk = require("which-key")

wk.setup({
    spec = {
        { "<leader>c", group = "code" },
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        {
            "<leader>?",
            function()
                wk.show({ global = false })
            end,
            desc = "Keymaps for this buffer",
        },
    },
})
