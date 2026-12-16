------------------------------------------------------------
-- Neovim 0.13 + lazy.nvim bootstrap
------------------------------------------------------------

vim.g.mapleader = " "
vim.g.maplocalleader = " "

------------------------------------------------------------
-- Bootstrap lazy.nvim
------------------------------------------------------------

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

------------------------------------------------------------
-- Load lazy
------------------------------------------------------------

require("lazy").setup("config.plugins")

------------------------------------------------------------
-- Config modules
------------------------------------------------------------

require("config.options")
require("config.ui")
require("config.toggleterm")
require("config.telescope")
require("config.cmp")
require("config.lsp")
require("config.dap")
require("config.keymaps")
