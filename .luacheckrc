std = "max"
globals = { "hl" }
max_line_length = false

-- Neovim provides the vim global at runtime
files["nvim/.config/nvim"] = { globals = { "vim" } }
