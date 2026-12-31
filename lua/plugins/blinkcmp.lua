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
            col = math.max(col - 1, 0)
            local ok, node = pcall(vim.treesitter.get_node, { pos = { row - 1, col } })
            if not ok or not node then
                local id = vim.fn.synIDtrans(vim.fn.synID(row, col + 1, 1))
                local name = vim.fn.synIDattr(id, "name")
                return name ~= "Comment" and name ~= "String"
            end
            while node do
                local t = node:type()
                if t:find("comment") or t:find("string") or t == "escape_sequence" then
                    return false
                end
                node = node:parent()
            end
            return true
        end,
        keymap = {
            preset = "default",
            ["<CR>"] = { "accept", "fallback" },
            ["<Tab>"] = { "accept", "snippet_forward", "fallback" },
        },    
    },
}

