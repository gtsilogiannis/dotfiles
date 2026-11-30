-- Editor options. Indentation per project comes from .editorconfig.

local o = vim.o

o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes"
o.wrap = false
o.scrolloff = 8
o.sidescrolloff = 8
o.splitright = true
o.splitbelow = true
o.mouse = "a"
o.winborder = "rounded"
o.laststatus = 3
o.smoothscroll = true
o.pumheight = 10
o.list = true
o.listchars = "tab:» ,trail:·,nbsp:␣"
o.fillchars = "eob: "

o.expandtab = true
o.shiftwidth = 4
o.tabstop = 4
o.smartindent = true

o.ignorecase = true
o.smartcase = true
o.inccommand = "split"

o.undofile = true
o.swapfile = false
o.confirm = true
o.updatetime = 250
o.timeoutlen = 400

-- Deferred because the clipboard provider probes wl-copy, which slows startup.
vim.schedule(function()
    o.clipboard = "unnamedplus"
end)
