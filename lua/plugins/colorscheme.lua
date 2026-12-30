return {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        require("tokyonight").setup({
            style = "night",
            transparent = true,
            styles = {
                comments = { italic = true },
                keywords = { italic = false },
                sidebars = "transparent",
                floats = "transparent",
            },
            on_highlights = function(hl, c)

                --- Python 

                hl['@function.builtin.python'] = { fg = c.blue}
                hl['@variable.python'] = { fg = c.red }
                hl['@string.python'] = { fg = c.green }
                hl['@number.python'] = { fg = c.orange }
                hl['@keyword.python'] = { fg = c.magenta}
                hl['@punctuation.special.python'] = { fg = c.orange, bold = true }

                --- General

                hl.LineNr = { fg = c.dark5 }
                hl.CursorLineNr = { fg = c.orange, bold = true }
                hl.Comment = { fg = "#7a83a8", italic = true }

            end,
        })
        vim.cmd.colorscheme("tokyonight")
    end,
}
