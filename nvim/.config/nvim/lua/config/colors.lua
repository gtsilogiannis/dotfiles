-- Colorscheme, reloaded whenever matugen rewrites lua/palette.lua.

vim.cmd.colorscheme("gtsilos")

local watcher = vim.uv.new_fs_event()
if not watcher then
    return
end

-- The directory is watched, not the file: a rewrite can replace the file and end a file watch.
local pending = false
watcher:start(vim.fn.stdpath("config") .. "/lua", {}, function(err, filename)
    if err or filename ~= "palette.lua" or pending then
        return
    end
    -- One write fires several events; reload once they settle.
    pending = true
    vim.defer_fn(function()
        pending = false
        if vim.g.colors_name == "gtsilos" then
            vim.cmd.colorscheme("gtsilos")
        end
    end, 150)
end)
