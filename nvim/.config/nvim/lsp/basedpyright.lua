-- Types and hover for Python. Ruff handles lint, formatting and imports.
return {
    cmd = { "basedpyright-langserver", "--stdio" },
    filetypes = { "python" },
    root_markers = { "pyproject.toml", "pyrightconfig.json", "setup.py", "setup.cfg", "requirements.txt", ".git" },
    settings = {
        basedpyright = {
            disableOrganizeImports = true,
            -- The default "recommended" mode flags almost every untyped call.
            analysis = { typeCheckingMode = "standard" },
        },
    },
}
