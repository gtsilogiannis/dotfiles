-- Treesitter parsers. The plugin only installs them; highlighting is built in.

vim.pack.add({
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

-- Installs in the background and skips parsers that are already present.
-- stylua: ignore
require("nvim-treesitter").install({
    "bash", "c", "cpp", "css", "diff", "gitcommit", "json", "lua", "luadoc",
    "markdown", "markdown_inline", "python", "qmljs", "query", "toml", "vim",
    "vimdoc", "yaml", "zsh",
})

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("treesitter", { clear = true }),
    desc = "Start treesitter highlighting",
    callback = function(args)
        -- Fails when the filetype has no parser or it is still installing.
        pcall(vim.treesitter.start, args.buf)
    end,
})
