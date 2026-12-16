------------------------------------------------------------
-- Debugging (nvim-dap) for C / C++
------------------------------------------------------------
-- One-time setup:  :MasonInstall codelldb
-- Programs must be compiled with -g (and ideally -O0). The `<leader>cm`
-- build mapping in after/ftplugin/c.lua already does this for single files.

local dap = require("dap")
local dapui = require("dapui")

------------------------------------------------------------
-- Adapters
------------------------------------------------------------

local mason_bin = vim.fn.stdpath("data") .. "/mason/bin/"

-- codelldb: works on Linux and macOS (installed through Mason)
dap.adapters.codelldb = {
  type = "server",
  port = "${port}",
  executable = {
    command = mason_bin .. "codelldb",
    args = { "--port", "${port}" },
  },
}

-- gdb: native DAP support needs gdb 14 or newer (`gdb --version`)
dap.adapters.gdb = {
  type = "executable",
  command = "gdb",
  args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
}

------------------------------------------------------------
-- Launch configurations
------------------------------------------------------------

-- Default to the current file without its extension, which is where
-- `<leader>cm` puts the binary for single-file builds.
local function pick_program()
  return vim.fn.input("Executable: ", vim.fn.expand("%:p:r"), "file")
end

local function pick_args()
  return vim.split(vim.fn.input("Arguments: "), " +", { trimempty = true })
end

dap.configurations.c = {
  {
    name = "Launch (codelldb)",
    type = "codelldb",
    request = "launch",
    program = pick_program,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
  },
  {
    name = "Launch with arguments (codelldb)",
    type = "codelldb",
    request = "launch",
    program = pick_program,
    args = pick_args,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
  },
  {
    name = "Launch (gdb)",
    type = "gdb",
    request = "launch",
    program = pick_program,
    cwd = "${workspaceFolder}",
    stopAtBeginningOfMainSubprogram = false,
  },
}

dap.configurations.cpp = dap.configurations.c

------------------------------------------------------------
-- UI: open on session start, close when it ends
------------------------------------------------------------

dapui.setup()

dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
  dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
  dapui.close()
end

-- Show variable values inline next to the code (optional plugin)
pcall(function()
  require("nvim-dap-virtual-text").setup()
end)

------------------------------------------------------------
-- Signs
------------------------------------------------------------

vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "CursorLine" })

------------------------------------------------------------
-- Keymaps
------------------------------------------------------------

local function map(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { silent = true, desc = desc })
end

-- Classic stepping keys
map("n", "<F5>", dap.continue, "Debug: start / continue")
map("n", "<F10>", dap.step_over, "Debug: step over")
map("n", "<F11>", dap.step_into, "Debug: step into")
map("n", "<F12>", dap.step_out, "Debug: step out")

-- Leader versions (some terminals and window managers swallow F-keys)
map("n", "<leader>dc", dap.continue, "Debug: start / continue")
map("n", "<leader>do", dap.step_over, "Debug: step over")
map("n", "<leader>di", dap.step_into, "Debug: step into")
map("n", "<leader>dO", dap.step_out, "Debug: step out")

map("n", "<leader>db", dap.toggle_breakpoint, "Debug: toggle breakpoint")
map("n", "<leader>dB", function()
  dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, "Debug: conditional breakpoint")

map("n", "<leader>dr", dap.repl.toggle, "Debug: REPL")
map("n", "<leader>dl", dap.run_last, "Debug: run last")
map("n", "<leader>dt", dap.terminate, "Debug: terminate")
map("n", "<leader>du", dapui.toggle, "Debug: toggle UI")
map({ "n", "v" }, "<leader>de", dapui.eval, "Debug: evaluate expression")
