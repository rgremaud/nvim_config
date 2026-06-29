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
--hrsh7th/cmp-nvim-lsp-signature-help
  { src = 'https://github.com/hrsh7th/cmp-nvim-lsp-signature-help',
  version='main',
  },
--hrsh7th/cmp-vsnip
  { src = 'https://github.com/hrsh7th/cmp-vsnip',
  version='main',
  },
--hrsh7th/vim-vsnip
  { src = 'https://github.com/hrsh7th/vim-vsnip',
  version='master',
  },
-- hrsh7th/cmp-nvim-lsp
  { src = 'https://github.com/hrsh7th/cmp-nvim-lsp',
  version='main',
  },
-- hrsh7th/cmp-buffer
  { src = 'https://github.com/hrsh7th/cmp-buffer',
  version='main',
  },
-- hrsh7th/cmp-path
  { src = 'https://github.com/hrsh7th/cmp-path',
  version='main',
  },
-- hrsh7th/cmp-cmdline
  { src = 'https://github.com/hrsh7th/cmp-cmdline',
  version='main',
  },
  -- nvim-cmp
  { src = 'https://github.com/hrsh7th/nvim-cmp',
  version='main',
  },
  -- bufferline.nvim
  { src = 'https://github.com/akinsho/bufferline.nvim',
  version='main',
  },
  -- nvim-highlight colors
  { src = 'https://github.com/brenoprata10/nvim-highlight-colors',
  version='main',
  },
  { src = 'https://github.com/nyoom-engineering/oxocarbon.nvim',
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
 -- { src = 'https://github.com/folke/tokyonight.nvim',
  --version='main',
  --},
  { src = 'https://github.com/nyoom-engineering/oxocarbon.nvim',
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

-- vim.lsp.enable("eslint")
vim.lsp.enable("denols")

-- set color scheme
--vim.cmd[[colorscheme tokyonight-storm]]
vim.opt.background = "dark"
vim.cmd("colorscheme oxocarbon")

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

-- Set up nvim-cmp
local cmp = require'cmp'

  cmp.setup({
    snippet = {
      -- REQUIRED - you must specify a snippet engine
      expand = function(args)
        vim.fn["vsnip#anonymous"](args.body) -- For `vsnip` users.
      end,
    },
    window = {
      -- RG uncommented below lines
       completion = cmp.config.window.bordered(),
       documentation = cmp.config.window.bordered(),
    },
    mapping = cmp.mapping.preset.insert({
      ['<C-b>'] = cmp.mapping.scroll_docs(-4),
      ['<C-f>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
    }),
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },
      { name = 'vsnip' }, -- For vsnip users.
    }, {
      { name = 'buffer' },
    })
  })

  -- To use git you need to install the plugin petertriho/cmp-git and uncomment lines below
  -- Set configuration for specific filetype.
  --[[ cmp.setup.filetype('gitcommit', {
    sources = cmp.config.sources({
      { name = 'git' },
    }, {
      { name = 'buffer' },
    })
 })
 require("cmp_git").setup() ]]--

  -- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
  cmp.setup.cmdline({ '/', '?' }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
      { name = 'buffer' }
    }
  })

  -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
  cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      { name = 'path' }
    }, {
      { name = 'cmdline' }
    }),
    matching = { disallow_symbol_nonprefix_matching = false }
  })

  -- Set up lspconfig.
  local capabilities = require('cmp_nvim_lsp').default_capabilities()
  -- Replace <YOUR_LSP_SERVER> with each lsp server you've enabled.
  vim.lsp.config('eslint', {
    capabilities = capabilities
  })
  vim.lsp.enable('eslint')

-- LSP Mappings + settings
local opts = { noremap=true, silent=true }
-- Basic diagnostic Mappings
vim.keymap.set('n', '<space>d', vim.diagnostic.open_float, opts)
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, opts)
vim.keymap.set('n', ']d', vim.diagnostic.goto_next, opts)
vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist, opts)

-- Uset an on_attach function to only map the following keys
-- after the language server attaches to the current buffer
local on_attach = function(client, bufnr)
  -- Enable completion triggered by <c-x><c-o>
  vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')

  -- Mappings to magical LSP functions!
  local bufopts = { noremap=true, silent=true, buffer=bufnr }
  vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, bufopts)
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, bufopts)
  vim.keymap.set('n', 'gk', vim.lsp.buf.hover, bufopts)
  vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, bufopts)
  vim.keymap.set('n', 'gK', vim.lsp.buf.signature_help, bufopts)
  vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, bufopts)
  vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, bufopts)
  vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, bufopts)
  vim.keymap.set('n', 'gr', vim.lsp.buf.references, bufopts)
  vim.keymap.set('n', '<space>f', function() vim.lsp.buf.format { async = true } end, bufopts)
end

-- The nvim-cmp almost supports LSP's capabilities so You should advertise it to LSP servers..
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Capabilities required for the visualstudio lsps (css, html, etc)
capabilities.textDocument.completion.completionItem.snippetSupport = true

-- Activate LSPs
-- All LSPs in this list need to be manually installed via NPM/PNPM/whatevs
local lspconfig = require('lspconfig')
local servers = { 'tailwindcss', 'ts_ls', 'jsonls', 'eslint' }
for _, lsp in pairs(servers) do
  lspconfig[lsp].setup {
    on_attach = on_attach,
    capabilites = capabilities,
  }
end

-- This is an interesting one, for some reason these two LSPs (CSS/HTML) need to
-- be activated separately outside of the above loop. If someone can tell me why,
-- send me a note...
lspconfig.cssls.setup {
  on_attach = on_attach,
  capabilities = capabilities
}

lspconfig.html.setup {
  on_attach = on_attach,
  capabilities = capabilities
}
