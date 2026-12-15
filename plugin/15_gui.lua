-- nvgpui (GPUI frontend): native ui2 instead of noice, per-filetype float fonts, rich popovers.
if vim.g.nvgpui then
    require("vim._core.ui2").enable({})

    require("nvgpui").setup({
        float_fonts = { default = ":h10.5" },
        rich = {
            font = "Segoe UI,Noto Sans,DejaVu Sans:h11",
            filetypes = { "blink-cmp-signature", "blink-cmp-documentation", "markdown" },
        },
    })

    -- <C-f>/<C-b> scroll the visible rich popover (hover, diagnostics, ...), else page as usual.
    for key, dir in pairs({ ["<C-f>"] = 1, ["<C-b>"] = -1 }) do
        vim.keymap.set("n", key, function()
            if not require("nvgpui").scroll(dir) then
                vim.cmd("normal! " .. vim.v.count1 .. vim.keycode(key))
            end
        end, { desc = "Scroll popover or page" })
    end
elseif vim.g.neovide then
    -- TODO: add any neovide specific stuff here
end
