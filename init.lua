-- set line numbers and relative line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- set tab to 2 spaces
vim.opt.tabstop = 2
vim.opt.softtabstop =2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

-- set leader to " "
vim.g.mapleader = " "

-- vim.pack for plugins
vim.pack.add({
  -- bufferline.nvim
  { src = 'https://github.com/akinsho/bufferline.nvim',
  version='main',
  },
  -- nvim-highlight colors
  { src = 'https://github.com/brenoprata10/nvim-highlight-colors',
  version='main',
  },
  -- nvim-emmet
  { src = 'https://github.com/olrtg/nvim-emmet',
  version='main',
  },
  -- nvim-treesitter
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter',
  version='main',
  },
  -- nvim-lspconfig
  { src = 'https://github.com/neovim/nvim-lspconfig',
  version='master',
  },
  -- mason lspconfig
  { src = 'https://github.com/mason-org/mason-lspconfig.nvim',
  version='main',
  },
  -- nvim mason
  { src = 'https://github.com/mason-org/mason.nvim',
  version='main',
  },
  -- nvim cmp
  { src = 'https://github.com/hrsh7th/nvim-cmp',
  version='main',
  },
  -- nvim linter
  { src = 'https://github.com/mfussenegger/nvim-lint',
  version='master',
  },
  -- color scheme
  { src = 'https://github.com/folke/tokyonight.nvim',
  version='main',
  },
  -- toggle term
  { src = 'https://github.com/akinsho/toggleterm.nvim',
  version='main',
  },	
  -- nvim web devicons
  { src = 'https://github.com/nvim-tree/nvim-web-devicons',
  version='master',
  },
  -- nvim telescope-fzf-native
  { src = 'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
  version='main',
  },
  -- plenary
  { src = 'https://github.com/nvim-lua/plenary.nvim',
  version='master',
  },
  -- nvim telescope
  { src = 'https://github.com/nvim-telescope/telescope.nvim',
  version='master',
  },
})

-- mason setup
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { 
    "eslint",
  },
})

-- vim.lsp.config("eslint", {
--  on_attach = function(client, bufnr)
--   vim.api.nvim_create_autocmd("BufWritePre", {
--      buffer = bufnr,
--      command = "EslintFixAll",
--    })
--  end,
-- })


vim.lsp.enable("eslint")
vim.lsp.enable("denols")

-- set color scheme
vim.cmd[[colorscheme tokyonight-storm]]

-- toggle term settings
require("toggleterm").setup({
  size = 20,
  open_mapping = [[<c-\>]],
  direction = "float", -- or "horizontal" / "vertical"
  float_opts = {
        border = "curved",
  },
  shade_terminals = true,
})

-- telescope settings
require("telescope").setup({})

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
vim.keymap.set("n", "<leader>fb", builtin.buffers, {})
vim.keymap.set("n", "<leader>fh", builtin.help_tags, {})
vim.keymap.set({ "n", "v" }, "<leader>xe", require('nvim-emmet').wrap_with_abbreviation)

-- nvim treesitter
require('nvim-treesitter').setup{
  install_dir = vim.fn.stdpath('data') .. '/site'
}

require('nvim-treesitter').install { 'javascript' }

vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.wo[0][0].foldmethod = 'expr'

-- nvim highlight colors
vim.opt.termguicolors = true
require('nvim-highlight-colors').setup({})

-- bufferline.nvim
require('bufferline').setup({})
