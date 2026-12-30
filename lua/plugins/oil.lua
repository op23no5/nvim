return {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("oil").setup({
            skip_confirm_for_simple_edits = true,
            default_file_explorer = true,
            view_options = { show_hidden = true },
            keymaps = {
                ["<C-h>"] = false, -- Harpoon 
                ["<C-l>"] = false, -- Harpoon
                ["q"] = "actions.close",
            },
        })

        vim.keymap.set("n", "<leader>cd", "<cmd>Oil<CR>", { desc = "explorer" })
    end,
}
