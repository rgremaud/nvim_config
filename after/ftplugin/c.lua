------------------------------------------------------------
-- C filetype settings (runs after Neovim's built-in ftplugin)
------------------------------------------------------------

------------------------------------------------------------
-- Indentation
------------------------------------------------------------

vim.opt_local.tabstop = 4
vim.opt_local.softtabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.expandtab = true -- set to false if you prefer real tabs

-- cindent is the right tool for C; smartindent is for other languages.
vim.opt_local.smartindent = false
vim.opt_local.cindent = true

-- Optional: align `case` with `switch`, as in the K&R book.
-- vim.opt_local.cinoptions:append(":0")

vim.opt_local.colorcolumn = "80"

------------------------------------------------------------
-- Build: `make` if there is a Makefile, otherwise gcc on this file
------------------------------------------------------------

local function build()
  vim.cmd("update")

  local has_makefile = vim.fn.filereadable("Makefile") == 1
    or vim.fn.filereadable("makefile") == 1

  -- -g -O0 so the debugger (nvim-dap) sees variables and line numbers
  vim.opt_local.makeprg = has_makefile and "make"
    or "gcc -Wall -Wextra -g -O0 -o %:r %"

  vim.cmd("silent make")
  vim.cmd("cwindow") -- opens the quickfix list only if there are errors
end

------------------------------------------------------------
-- Run the compiled binary (same name as the file, no extension)
------------------------------------------------------------

local function run()
  local exe = vim.fn.expand("%:p:r")
  if vim.fn.executable(exe) == 0 then
    vim.notify("No executable at " .. exe .. " (build first)", vim.log.levels.WARN)
    return
  end
  require("toggleterm").exec(vim.fn.shellescape(exe))
end

------------------------------------------------------------
-- Switch between foo.c and foo.h (asks clangd directly)
------------------------------------------------------------

local function switch_source_header()
  local bufnr = vim.api.nvim_get_current_buf()
  local client = vim.lsp.get_clients({ bufnr = bufnr, name = "clangd" })[1]
  if not client then
    vim.notify("clangd is not attached to this buffer", vim.log.levels.WARN)
    return
  end

  local params = vim.lsp.util.make_text_document_params(bufnr)
  client:request("textDocument/switchSourceHeader", params, function(err, result)
    if err then
      vim.notify(err.message, vim.log.levels.ERROR)
    elseif not result then
      vim.notify("No matching source/header file found", vim.log.levels.INFO)
    else
      vim.cmd.edit(vim.uri_to_fname(result))
    end
  end, bufnr)
end

------------------------------------------------------------
-- Buffer-local keymaps
------------------------------------------------------------

local function map(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { buffer = true, silent = true, desc = desc })
end

map("<leader>cm", build, "C: build")
map("<leader>cr", run, "C: run binary")
map("<leader>ch", switch_source_header, "C: switch source/header")
