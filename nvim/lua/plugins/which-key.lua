return {
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        init = function()
            vim.o.timeout = true
            vim.o.timeoutlen = 300
        end,
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            spec = {
                { "<leader>b", group = "Sidebar" },
                { "<leader>f", group = "Search" },
                { "<leader>s", group = "Search" },
                { "<leader>d", group = "Diagnostics" },
                { "<leader>l", group = "Lazy" },
                { "<leader>m", group = "Mason" },
                { "<leader>o", group = "Jump" },
                { "<leader>i", group = "Jump" },
                { "<leader>ca", group = "LSP" },
            }
        },
    },
}
