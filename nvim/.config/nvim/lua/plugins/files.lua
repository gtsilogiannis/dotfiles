-- yazi in a floating window, also opened instead of netrw for directories.

vim.pack.add({
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/mikavilpas/yazi.nvim" },
})

-- netrw would open first for "nvim <directory>".
vim.g.loaded_netrwPlugin = 1

-- Set up once the UI is ready, so a directory given on the command line opens in yazi.
vim.api.nvim_create_autocmd("UIEnter", {
    group = vim.api.nvim_create_augroup("files", { clear = true }),
    desc = "Set up yazi.nvim",
    once = true,
    callback = function()
        require("yazi").setup({
            open_for_directories = true,
            integrations = {
                grep_in_directory = "fzf-lua",
                grep_in_selected_files = "fzf-lua",
            },
        })
    end,
})

vim.keymap.set("n", "<leader>e", function()
    require("yazi").yazi()
end, { desc = "Files at current file" })
vim.keymap.set("n", "<leader>E", "<cmd>Yazi cwd<CR>", { desc = "Files in working directory" })
