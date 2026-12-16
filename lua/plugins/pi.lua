return {
    "carderne/pi-nvim",
    opts = { set_default_keymaps = false },
    keys = {
        {
            "<leader>aa",
            "<cmd>Pi<CR>",
            mode = { "n", "v" },
            desc = "Pi: prompt",
        },
        {
            "<leader>af",
            "<cmd>PiSendFile<CR>",
            desc = "Pi: send file",
        },
        {
            "<leader>ab",
            "<cmd>PiSendBuffer<CR>",
            desc = "Pi: send buffer",
        },
        { "<leader>as", ":PiSendSelection<CR>", mode = "v", desc = "Pi: send selection" },
        { "<leader>ap", "<cmd>PiPing<CR>", desc = "Pi: ping" },
        { "<leader>aS", "<cmd>PiSessions<CR>", desc = "Pi: sessions" },
    },
}
