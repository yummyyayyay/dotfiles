return {
    {
        "lewis6991/gitsigns.nvim",
        config = function()
            require("gitsigns").setup({
                   on_attach = function()
                       vim.keymap.set("n", "]h", function()
 require("gitsigns").jump_hunk("next") end, { silent = true })
                       vim.keymap.set("n", "[h", function()
 require("gitsigns").jump_hunk("prev") end, { silent = true })
                       vim.keymap.set("n", "<leader>hs", function()
 require("gitsigns").stage_hunk() end, { silent = true })
                   end,
               })
        end,
    }
}

