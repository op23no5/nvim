return {
    "saghen/blink.cmp",
    version = "1.*",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
        enabled = function()
            if vim.bo.filetype == "oil" then 
                return false
            end
            local row, col = unpack(vim.api.nvim_win_get_cursor(0))
            local ok, node = pcall(vim.treesitter.get_node, {
                pos = { row - 1, math.max(col - 1, 0) },
            })
            if not ok or not node then
                return true
            end

            local strings = {
                string = true,
                string_content = true,
                string_literal = true,
                raw_string_literal = true,
                string_fragment = true,
                template_string = true,
                escape_sequence = true,
            }
            return not strings[node:type()]
        end,

        keymap = {
            preset = "default",
            ["<CR>"] = { "accept", "fallback" },
        },
        completion = {
            documentation = { auto_show = true, auto_show_delay_ms = 200 },
        },
        signature = { enabled = true },
        sources = {
            default = { "lsp", "path", "snippets", "buffer" },
        },
    },
}

