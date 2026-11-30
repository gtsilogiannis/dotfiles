-- Runs shellcheck and shfmt itself when they are on PATH.
return {
    cmd = { "bash-language-server", "start" },
    filetypes = { "sh", "bash" },
    root_markers = { ".git" },
}
