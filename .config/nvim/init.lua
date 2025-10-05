vim.g.mapleader = ","

-- =======================
-- Plugins
-- =======================

-- Disable built-in plugins
local disabled_built_ins = {
    "2html_plugin", "getscript", "getscriptPlugin", "gzip", "logipat",
    "netrw", "netrwPlugin", "netrwSettings", "netrwFileHandlers",
    "matchit", "tar", "tarPlugin", "rrhelper", "spellfile_plugin",
    "vimball", "vimballPlugin", "zip", "zipPlugin", "tutor", "rplugin",
    "synmenu", "optwin", "compiler", "bugreport", "ftplugin"
}

for _, plugin in pairs(disabled_built_ins) do
    vim.g["loaded_" .. plugin] = 1
end

-- Configure `lazy.nvim`
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
vim.fn.system(
    { "git", "clone", 
        "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", 
        "--branch=stable", -- latest stable release
        lazypath })
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
    { "catppuccin/nvim", name = "catpuccin", lazy = true },
    { 
        "nvim-tree/nvim-tree.lua", 
        dependencies = {
            "nvim-tree/nvim-web-devicons",
            lazy = true
        },
        config = function(_)
            require("nvim-tree").setup({})
        end
    }
}

require("lazy").setup({
	spec = plugins
})

-- =======================
-- Settings
-- =======================

-- General
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"
vim.opt.clipboard = "unnamedplus"

-- UI/UX 
vim.cmd.colorscheme("catppuccin")

vim.opt.termguicolors = true  -- Enable 24-bit RGB colors
vim.opt.relativenumber = true -- Show relative line numbers
vim.opt.cursorline = true     -- Highlight current line
vim.opt.scrolloff = 18        -- Keep lines above/below cursor
vim.opt.signcolumn = "yes"

-- Indentation
local indent = 4
vim.opt.autoindent = true    -- Auto indentation
vim.opt.expandtab = true     -- Convert tabs to spaces
vim.opt.tabstop = indent     -- Spaces per tab
vim.opt.softtabstop = indent -- backspace removes `indent` spaces
vim.opt.shiftwidth = indent  -- Spaces per indentation
vim.opt.shiftround = true    -- Round indent to multiple of shiftwidth


-- =======================
-- Keymap
-- =======================

-- See `:help vim.keymap.set()` for more info
-- Leader key is configured at the beginning of this file

local opts = { noremap = true, silent = true }

-- Reload configuration without restarting
vim.keymap.set("n", "<leader>r", ":so %<CR>", opts)

-- Leave insert mode with `jk`
vim.keymap.set("i", "jk", "<Esc>", opts)

-- Fast quitting and saving
vim.keymap.set("n", "<leader>q", ":qa!<CR>", opts)
vim.keymap.set("n", "<leader>s", ":w<CR>", opts)

-- Learn it the hard way
vim.keymap.set({"n", "i", "v"}, "<Up>", function() print("Use k!") end, {})
vim.keymap.set({"n", "i", "v"}, "<Down>", function() print("Use j!") end, {})
vim.keymap.set({"n", "i", "v"}, "<Left>", function() print("Use h!") end, {})
vim.keymap.set({"n", "i", "v"}, "<Right>", function() print("Use l!") end, {})

-- Window navigation
vim.keymap.set("n", "<C-H>", "<C-w>h", opts)
vim.keymap.set("n", "<C-J>", "<C-w>j", opts)
vim.keymap.set("n", "<C-K>", "<C-w>k", opts)
vim.keymap.set("n", "<C-L>", "<C-w>l", opts)

-- Window resizing
vim.keymap.set("n", "<C-S-H>", ":vertical resize -2<CR>", opts)  -- Shrink pane horizontally (to the left)
vim.keymap.set("n", "<C-S-L>", ":vertical resize +2<CR>", opts)  -- Expand pane horizontally (to the right)
vim.keymap.set("n", "<C-S-K>", ":resize -2<CR>", opts)           -- Shrink pane vertically (up)
vim.keymap.set("n", "<C-S-J>", ":resize +2<CR>", opts)           -- Expand pane vertically (down)


-- Plugins

-- File Explorer (NvimTree)
vim.keymap.set("n", "<leader>b", ":NvimTreeToggle<CR>", { desc = "Toggle Explorer" })
vim.keymap.set("n", "<leader>e", ":NvimTreeFocus<CR>", { desc = "Focus Explorer" })
