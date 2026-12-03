-- Neovim config: options, keymaps and autocommands from lua/config,
-- plugins from lua/plugins, language servers from lsp/.

-- Leader has to be set before any mapping that uses it.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.colors")
require("config.statusline")
require("config.keymaps")
require("config.autocmds")

-- Hooks first, so they also run when a plugin is installed.
require("config.pack")
require("plugins.treesitter")
require("plugins.completion")
require("plugins.icons")
require("plugins.picker")
require("plugins.git")
require("plugins.format")
require("plugins.keys")
require("plugins.files")

require("config.lsp")
