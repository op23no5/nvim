return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    dependencies = { "mason-org/mason.nvim" },
    build = ":TSUpdate", 
    config = function()
        require("nvim-treesitter").install({
            "python", "lua", "rust", "html", "css", "javascript",
        })

        vim.api.nvim_create_autocmd("FileType", {
            callback = function()
                pcall(vim.treesitter.start)
            end,
        })
    end,
}
