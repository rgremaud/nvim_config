------------------------------------------------------------
-- LSP (Neovim 0.13+ native API)
------------------------------------------------------------

------------------------------------------------------------
-- Mason setup
------------------------------------------------------------

require("mason").setup()

require("mason-lspconfig").setup({
  ensure_installed = {
    "eslint",
    "ts_ls",
    "jsonls",
    "html",
    "cssls",
    "lua_ls",
    "clangd",
  },
})

------------------------------------------------------------
-- Capabilities (from nvim-cmp)
------------------------------------------------------------

local capabilities = require("cmp_nvim_lsp").default_capabilities()

capabilities.textDocument.completion.completionItem.snippetSupport = true

------------------------------------------------------------
-- Shared on_attach
------------------------------------------------------------

local on_attach = function(_, bufnr)

  local opts = { noremap = true, silent = true, buffer = bufnr }

  -- Navigation
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
  vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)

  -- Hover / signature
  vim.keymap.set("n", "gk", vim.lsp.buf.hover, opts)
  vim.keymap.set("n", "gK", vim.lsp.buf.signature_help, opts)

  -- Actions
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)

  -- Diagnostics
  vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
  vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
  vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)

  -- Format
  vim.keymap.set("n", "<leader>f", function()
    vim.lsp.buf.format({ async = true })
  end, opts)

end

------------------------------------------------------------
-- Helper: register LSP server
------------------------------------------------------------

local function setup(server, config)
  vim.lsp.config(server, config or {})
  vim.lsp.enable(server)
end

------------------------------------------------------------
-- Servers
------------------------------------------------------------

setup("eslint", {
  on_attach = on_attach,
  capabilities = capabilities,
})

setup("clangd", {
  on_attach = on_attach,
  capabilities = capabilities,
})

setup("ts_ls", {
  on_attach = on_attach,
  capabilities = capabilities,
})

setup("jsonls", {
  on_attach = on_attach,
  capabilities = capabilities,
})

setup("html", {
  on_attach = on_attach,
  capabilities = capabilities,
})

setup("cssls", {
  on_attach = on_attach,
  capabilities = capabilities,
})

setup("lua_ls", {
  on_attach = on_attach,
  capabilities = capabilities,

  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        checkThirdParty = false,
      },
    },
  },
})
