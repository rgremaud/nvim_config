------------------------------------------------------------
-- lazy.nvim plugin specification
------------------------------------------------------------

return {

  ------------------------------------------------------------
  -- LSP
  ------------------------------------------------------------
  { "neovim/nvim-lspconfig" },

  { "williamboman/mason.nvim", config = true },
  { "williamboman/mason-lspconfig.nvim" },

  ------------------------------------------------------------
  -- Completion
  ------------------------------------------------------------
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "hrsh7th/cmp-buffer" },
  { "hrsh7th/cmp-path" },
  { "hrsh7th/cmp-cmdline" },
  { "hrsh7th/cmp-vsnip" },
  { "hrsh7th/cmp-nvim-lsp-signature-help" },
  { "hrsh7th/vim-vsnip" },

  ------------------------------------------------------------
  -- Treesitter
  ------------------------------------------------------------
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("config.treesitter")
    end,
  },

  ------------------------------------------------------------
  -- Telescope
  ------------------------------------------------------------
  { "nvim-lua/plenary.nvim" },

  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
  },

  {
    "nvim-telescope/telescope-fzf-native.nvim",
    build = "make",
  },

  ------------------------------------------------------------
  -- UI
  ------------------------------------------------------------
  { "nvim-tree/nvim-web-devicons" },

  {
    "akinsho/bufferline.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
  },

  { "brenoprata10/nvim-highlight-colors" },

  { "nyoom-engineering/oxocarbon.nvim",
    lazy=false,
    priority=1000,
    config = function()
    vim.cmd.colorscheme("oxocarbon")
    end,
  },

  ------------------------------------------------------------
  -- Debugging 
  ------------------------------------------------------------
  { "mfussenegger/nvim-dap" },
  {
    "rcarriga/nvim-dap-ui",
    dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
  },
  { "theHamsta/nvim-dap-virtual-text" },
  ------------------------------------------------------------
  -- Terminal
  ------------------------------------------------------------
  { "akinsho/toggleterm.nvim" },

  ------------------------------------------------------------
  -- Misc
  ------------------------------------------------------------
  { "olrtg/nvim-emmet" },
  { "mfussenegger/nvim-lint" },

}
