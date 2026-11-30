-- Build hooks for vim.pack plugins.

vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("pack", { clear = true }),
    desc = "Rebuild treesitter parsers after an update",
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "nvim-treesitter" and kind == "update" then
            -- An update can run before the plugin is loaded in this session.
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end
    end,
})
