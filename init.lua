vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- locals --

local key = vim.keymap.set
local enablelsp = vim.lsp.enable
local cmd = vim.cmd
local api = vim.api
local vo = vim.o

-- options --
vo.number = true
vo.relativenumber = true
vo.ignorecase = true
vo.cursorline = true
vo.shiftwidth = 4
vo.tabstop = 4
vo.expandtab= true
vo.smartindent = true
vo.mouse = ""
vo.termguicolors = true

-- window settings --
vo.winblend = 0

api.nvim_create_autocmd("ColorScheme", {
    pattern = "*",
  callback = function()
        api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
        api.nvim_set_hl(0, "FloatBorder", { bg = "NONE" })
        api.nvim_set_hl(0, "FloatTitle", { fg = "NONE", bg = "NONE" })
    end,
})

-- keybinds --

key("n", "<leader>cd", cmd.Ex, { desc = " explorer "} )
key("n", "<M-;>", ":vnew<CR>", { desc = " empty vertical window "} )
key("n", "<M-'>", ":quit<CR>", { desc = " quit "} )
key("n", "<M-1>", "<C-w>h", { desc = "left window" })
key("n", "<M-2>", "<C-w>l", { desc = "right window" })
key("n", "<leader>tt", function()
    if vim.bo.modifiable and vim.fn.expand("%") ~= "" then
        vim.cmd("silent! update")
    end
    vim.cmd("term")
end, { desc = " terminal "} )

-- enable lsp --

enablelsp("pylsp")
enablelsp("lua_ls")
enablelsp("rust_analyzer")
enablelsp("pyright")
enablelsp("clangd")
enablelsp("clang_format")

-- require --



-- lazy --
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
    spec = {
        { import = "plugins" },
    },
    change_detection = { notify = false },
})


