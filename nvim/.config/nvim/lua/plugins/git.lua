-- Git changes in the sign column, with hunk actions and blame.

vim.pack.add({
    { src = "https://github.com/lewis6991/gitsigns.nvim" },
})

local gitsigns = require("gitsigns")

gitsigns.setup({
    on_attach = function(buf)
        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
        end

        -- In diff mode ]c and [c keep their built-in meaning.
        map("n", "]c", function()
            if vim.wo.diff then
                vim.cmd.normal({ "]c", bang = true })
            else
                gitsigns.nav_hunk("next")
            end
        end, "Next git change")
        map("n", "[c", function()
            if vim.wo.diff then
                vim.cmd.normal({ "[c", bang = true })
            else
                gitsigns.nav_hunk("prev")
            end
        end, "Previous git change")

        map("n", "<leader>gs", gitsigns.stage_hunk, "Stage hunk")
        map("n", "<leader>gr", gitsigns.reset_hunk, "Reset hunk")
        map("v", "<leader>gs", function()
            gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Stage selected lines")
        map("v", "<leader>gr", function()
            gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Reset selected lines")
        map("n", "<leader>gS", gitsigns.stage_buffer, "Stage file")
        map("n", "<leader>gR", gitsigns.reset_buffer, "Reset file")
        map("n", "<leader>gp", gitsigns.preview_hunk, "Preview hunk")
        map("n", "<leader>gb", function()
            gitsigns.blame_line({ full = true })
        end, "Blame line")
        map("n", "<leader>gB", gitsigns.blame, "Blame file")
        map("n", "<leader>gt", gitsigns.toggle_current_line_blame, "Toggle inline blame")
        map("n", "<leader>gd", gitsigns.diffthis, "Diff against index")

        map({ "o", "x" }, "ih", gitsigns.select_hunk, "Inside hunk")
    end,
})
