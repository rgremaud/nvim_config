------------------------------------------------------------
-- General Keymaps
------------------------------------------------------------

local opts = { noremap = true, silent = true }

------------------------------------------------------------
-- Clear search highlight
------------------------------------------------------------

vim.keymap.set("n", "<leader>nh", function()
  vim.cmd("nohlsearch")
end, opts)

------------------------------------------------------------
-- Window navigation
------------------------------------------------------------

vim.keymap.set("n", "<C-h>", "<C-w>h", opts)
vim.keymap.set("n", "<C-j>", "<C-w>j", opts)
vim.keymap.set("n", "<C-k>", "<C-w>k", opts)
vim.keymap.set("n", "<C-l>", "<C-w>l", opts)

------------------------------------------------------------
-- Window management
------------------------------------------------------------

vim.keymap.set("n", "<leader>sv", "<C-w>v", opts) -- split vertical
vim.keymap.set("n", "<leader>sh", "<C-w>s", opts) -- split horizontal
vim.keymap.set("n", "<leader>se", "<C-w>=", opts) -- equal size
vim.keymap.set("n", "<leader>sx", "<cmd>close<CR>", opts)

------------------------------------------------------------
-- Buffers
------------------------------------------------------------

vim.keymap.set("n", "<S-l>", "<cmd>bnext<CR>", opts)
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<CR>", opts)
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", opts)

------------------------------------------------------------
-- File explorer (netrw fallback)
------------------------------------------------------------

vim.keymap.set("n", "<leader>e", "<cmd>Ex<CR>", opts)

------------------------------------------------------------
-- Terminal (ToggleTerm)
------------------------------------------------------------

vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], opts)

------------------------------------------------------------
-- Telescope (your original mappings preserved)
------------------------------------------------------------

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files, opts)
vim.keymap.set("n", "<leader>fg", builtin.live_grep, opts)
vim.keymap.set("n", "<leader>fb", builtin.buffers, opts)
vim.keymap.set("n", "<leader>fh", builtin.help_tags, opts)

------------------------------------------------------------
-- Emmet
------------------------------------------------------------

vim.keymap.set(
  { "n", "v" },
  "<leader>xe",
  require("nvim-emmet").wrap_with_abbreviation,
  opts
)
