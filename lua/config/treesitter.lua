------------------------------------------------------------
-- Treesitter (nvim-treesitter `main` branch)
------------------------------------------------------------
-- The `main` branch is a rewrite: there is no `nvim-treesitter.configs`,
-- no `ensure_installed`, and no `highlight = { enable = true }`.
-- You install parsers explicitly and start highlighting yourself.
--
-- Requirements: a C compiler and the `tree-sitter` CLI on your PATH
-- (for example `:MasonInstall tree-sitter-cli`).

local ok, ts = pcall(require, "nvim-treesitter")
if not ok then
  return
end

ts.setup({})

------------------------------------------------------------
-- Parsers (async; already-installed parsers are skipped)
------------------------------------------------------------

ts.install({
  -- C work
  "c",
  "cpp",
  "make",
  "cmake",
  "bash",
  -- Neovim / config
  "lua",
  "vim",
  "vimdoc",
  "query",
  -- Docs
  "markdown",
  "markdown_inline",
  -- Web (kept from the previous config)
  "javascript",
  "typescript",
  "html",
  "css",
  "json",
})

------------------------------------------------------------
-- Start highlighting for every filetype that has a parser
------------------------------------------------------------

-- Treesitter indent is experimental and only worth using for some
-- languages. C and C++ keep Neovim's built-in `cindent`, which is better.
local ts_indent = {
  lua = true,
  javascript = true,
  javascriptreact = true,
  typescript = true,
  typescriptreact = true,
  html = true,
  css = true,
}

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
  callback = function(args)
    -- pcall: fails quietly if no parser exists (or isn't installed yet)
    if not pcall(vim.treesitter.start, args.buf) then
      return
    end

    if ts_indent[args.match] then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
