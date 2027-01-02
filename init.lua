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

-- enable lsp --

enablelsp("pylsp")
enablelsp("lua_ls")
enablelsp("rust_analyzer")
enablelsp("pyright")
enablelsp("clang")
enablelsp("clangformat")
enablelsp("jsonls")
enablelsp("prettier")
enablelsp("taplo")
enablelsp("julials")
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


-- floating term -- 

local state = {
    floating = {
        buf = -1,
        win = -1,
    },
}

local function create_floating_window(opts)
    opts = opts or {}
    local width = opts.width or math.floor(vim.o.columns * 0.9)
    local height = opts.height or math.floor(vim.o.lines * 0.9)

    local col = math.floor((vim.o.columns - width) / 2)
    local row = math.floor((vim.o.lines - height) / 2)

    local buf = nil
    if vim.api.nvim_buf_is_valid(opts.buf) then
        buf = opts.buf
    else
        buf = vim.api.nvim_create_buf(false, true)
    end
    local win_config = {
        relative = "editor",
        width = width,
        height = height,
        col = col,
        row = row,
        style = "minimal",
        border = "rounded",
    }
    local win = vim.api.nvim_open_win(buf, true, win_config)
    return { buf = buf, win = win }
end
local toggle_terminal = function()
    if not vim.api.nvim_win_is_valid(state.floating.win) then
        state.floating = create_floating_window({ buf = state.floating.buf })
        if vim.bo[state.floating.buf].buftype ~= "terminal" then
            vim.cmd.terminal()
        end
    else
        vim.api.nvim_win_hide(state.floating.win)
    end
end
vim.api.nvim_create_user_command("Floaterminal", toggle_terminal, {})
key({ "n"}, "<leader>tt", toggle_terminal, { desc = "toggle terminal" })

-- yank highlight --

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
    callback = function()
        vim.hl.hl_op()
    end,
})
