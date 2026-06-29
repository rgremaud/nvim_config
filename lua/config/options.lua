------------------------------------------------------------
-- General Options
------------------------------------------------------------

local opt = vim.opt

------------------------------------------------------------
-- Leader Key
------------------------------------------------------------

vim.g.mapleader = " "
vim.g.maplocalleader = " "

------------------------------------------------------------
-- Appearance
------------------------------------------------------------

opt.number = true
opt.relativenumber = true

opt.termguicolors = true
opt.background = "dark"

opt.signcolumn = "yes"

opt.cursorline = true

------------------------------------------------------------
-- Tabs / Indentation
------------------------------------------------------------

opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.expandtab = true

opt.smartindent = true

------------------------------------------------------------
-- Search
------------------------------------------------------------

opt.ignorecase = true
opt.smartcase = true

opt.hlsearch = false
opt.incsearch = true

------------------------------------------------------------
-- Scrolling
------------------------------------------------------------

opt.scrolloff = 8
opt.sidescrolloff = 8

------------------------------------------------------------
-- Splits
------------------------------------------------------------

opt.splitbelow = true
opt.splitright = true

------------------------------------------------------------
-- Mouse
------------------------------------------------------------

opt.mouse = "a"

------------------------------------------------------------
-- Clipboard
------------------------------------------------------------

opt.clipboard = "unnamedplus"

------------------------------------------------------------
-- Folding (Treesitter)
------------------------------------------------------------

opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldenable = false

------------------------------------------------------------
-- Misc
------------------------------------------------------------

opt.updatetime = 250

opt.timeoutlen = 300

opt.completeopt = {
  "menu",
  "menuone",
  "noselect",
}

opt.swapfile = false
opt.backup = false
opt.writebackup = false

opt.undofile = true

opt.wrap = false
