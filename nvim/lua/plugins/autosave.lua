return {
    "pocco81/auto-save.nvim",
    config = function()
        require("auto-save").setup({
            enabled = true, -- autoload 
            trigger_events = { "InsertLeave", "TextChanged" },
            debounce_delay = 135, --ms for saving stuff
        })
        
        -- toggle autosave
        vim.keymap.set("n", "<leader>n", "<cmd>ASToggle<cr>", { desc = "Toggle auto‑save" })
    end,
}
