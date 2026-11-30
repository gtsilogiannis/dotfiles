-- Neovim config: options, keymaps and autocommands from lua/config.

-- Leader has to be set before any mapping that uses it.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.autocmds")
