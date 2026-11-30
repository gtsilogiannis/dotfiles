-- Language servers. Each one is configured in lsp/<name>.lua.

vim.lsp.enable({ "clangd", "basedpyright", "ruff", "lua_ls", "bashls", "qmlls" })

vim.diagnostic.config({
    severity_sort = true,
    virtual_text = { severity = { min = vim.diagnostic.severity.WARN } },
})

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp", { clear = true }),
    desc = "Buffer settings for language servers",
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        -- basedpyright already answers hover for Python.
        if client and client.name == "ruff" then
            client.server_capabilities.hoverProvider = false
        end
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = args.buf, desc = "Go to definition" })
    end,
})
