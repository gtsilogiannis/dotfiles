-- Completion with blink.cmp. It also adds its capabilities to every LSP client.

vim.pack.add({
    -- The prebuilt fuzzy matcher is only downloaded when on a release tag.
    { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

require("blink.cmp").setup({
    keymap = { preset = "enter" },
    completion = {
        documentation = { auto_show = true },
    },
    signature = { enabled = true },
    fuzzy = { implementation = "prefer_rust_with_warning" },
})
