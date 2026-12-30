return {
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            local transparent = require('lualine.themes.auto')
            for _, mode in pairs(transparent) do
                if mode.c then
                    mode.c.bg = nil
                end
            end
            require('lualine').setup({
                options = { theme = transparent },
            })
            vim.api.nvim_set_hl(0, "StatusLine", { bg = "NONE" })
            vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "NONE" })
        end,
    },
}
