local key = vim.keymap.set
local tvapi = vim.api.nvim_set_hl

return {
    {
        'nvim-telescope/telescope.nvim', version = '*',
        dependencies = {
            'nvim-lua/plenary.nvim',
            config = function()
                local builtin = require('telescope.builtin')
                tvapi(0, "TelescopeNormal", { bg = "none" })
                tvapi(0, "TelescopeBorder", { bg = "none" })
                tvapi(0, "TelescopePromptNormal", { bg = "none" })
                tvapi(0, "TelescopePromptBorder", { bg = "none" })
                tvapi(0, "TelescopeResultsNormal", { bg = "none" })
                tvapi(0, "TelescopeResultsBorder", { bg = "none" })
                tvapi(0, "TelescopePreviewNormal", { bg = "none" })
                tvapi(0, "TelescopePreviewBorder", { bg = "none" })

                key('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
                key('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
                key('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
                key('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
            end,
        }
    }
}
