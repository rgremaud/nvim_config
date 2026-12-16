------------------------------------------------------------
-- LSP (Neovim 0.11+ native API)
------------------------------------------------------------

------------------------------------------------------------
-- Mason
------------------------------------------------------------

require("mason").setup()

require("mason-lspconfig").setup({
  ensure_installed = {
    "clangd",
    "lua_ls",
    "eslint",
    "ts_ls",
    "jsonls",
    "html",
    "cssls",
  },
  -- We call vim.lsp.enable() ourselves below.
  automatic_enable = false,
})

------------------------------------------------------------
-- Shared defaults for every server
------------------------------------------------------------

vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

------------------------------------------------------------
-- Server-specific settings
------------------------------------------------------------

vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",          -- index the whole project in the background
    "--clang-tidy",                -- clang-tidy checks (built into clangd)
    "--header-insertion=iwyu",     -- auto-add #includes on completion
    "--completion-style=detailed",
    "--function-arg-placeholders=false",
  },
  -- Used only when there is no compile_commands.json / compile_flags.txt,
  -- e.g. a loose practice file. Deliberately no -std=... so this stays
  -- valid for both C and C++ files.
  init_options = {
    fallbackFlags = { "-Wall", "-Wextra" },
  },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace = {
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME },
      },
    },
  },
})

------------------------------------------------------------
-- Enable servers
------------------------------------------------------------

vim.lsp.enable({
  "clangd",
  "lua_ls",
  "eslint",
  "ts_ls",
  "jsonls",
  "html",
  "cssls",
})

------------------------------------------------------------
-- Diagnostics display
------------------------------------------------------------

vim.diagnostic.config({
  virtual_text = { spacing = 2, prefix = "●" },
  severity_sort = true,
  float = { border = "rounded", source = true },
})

------------------------------------------------------------
-- Buffer-local keymaps, applied to every server on attach
------------------------------------------------------------
-- Prefix `<leader>c` = "code". Debugging lives under `<leader>d` (dap.lua),
-- so nothing here is a prefix of anything else (no timeoutlen lag).

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
    end

    -- Navigation
    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
    map("gi", vim.lsp.buf.implementation, "Go to implementation") -- shadows built-in `gi`
    map("gr", vim.lsp.buf.references, "References")

    -- Hover / signature
    map("gk", vim.lsp.buf.hover, "Hover")
    map("gK", vim.lsp.buf.signature_help, "Signature help")

    -- Actions
    map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map("<leader>ca", vim.lsp.buf.code_action, "Code action")
    map("<leader>cf", function()
      vim.lsp.buf.format({ async = true })
    end, "Format buffer")

    -- Diagnostics
    map("[d", function()
      vim.diagnostic.jump({ count = -1, float = true })
    end, "Previous diagnostic")
    map("]d", function()
      vim.diagnostic.jump({ count = 1, float = true })
    end, "Next diagnostic")
    map("<leader>cd", vim.diagnostic.open_float, "Line diagnostics")

    -- Inlay hints (clangd shows parameter names and deduced types)
    if client and client:supports_method("textDocument/inlayHint") then
      map("<leader>ct", function()
        local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
        vim.lsp.inlay_hint.enable(not enabled, { bufnr = bufnr })
      end, "Toggle inlay hints")
    end
  end,
})
