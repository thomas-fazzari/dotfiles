local dap = require "dap"
local dap_view = require "dap-view"

local adapter = {
  type = "executable",
  command = vim.fn.exepath "netcoredbg",
  args = { "--interpreter=vscode" },
}

dap.adapters.coreclr = adapter
dap.adapters.netcoredbg = adapter

local function pick_dll()
  return require("dap.utils").pick_file {
    filter = function(path)
      local lower = path:lower()
      return vim.endswith(lower, ".dll")
        and (lower:find("/bin/debug/", 1, true) or lower:find("/bin/release/", 1, true)) ~= nil
    end,
    executables = false,
  }
end

dap.configurations.cs = {
  {
    type = "coreclr",
    name = "Launch (select dll)",
    request = "launch",
    program = pick_dll,
    cwd = function()
      return vim.fn.getcwd()
    end,
  },
}

vim.fn.sign_define("DapBreakpoint", { text = "⚪", texthl = "DiagnosticInfo" })
vim.fn.sign_define("DapStopped", { text = "🔴", texthl = "DiagnosticError" })
vim.fn.sign_define("DapBreakpointRejected", { text = "⭕", texthl = "DiagnosticWarn" })

-- emmylua checks dapview.Config as the full config, even on an inline table with a cast, so we cast a local
local view_config = {
  winbar = { default_section = "scopes" },
  hover = { border = "rounded" },
  -- Opens with a session and closes when the last one ends
  auto_toggle = true,
}
dap_view.setup(view_config --[[@as dapview.Config]])

local map = vim.keymap.set

map("n", "<F5>", function()
  dap.continue()
end, { desc = "DAP: continue/start" })

map("n", "<F8>", function()
  dap.step_out()
end, { desc = "DAP: step out" })

map("n", "<F9>", function()
  dap.toggle_breakpoint()
end, { desc = "DAP: toggle breakpoint" })

map("n", "<F10>", function()
  dap.step_over()
end, { desc = "DAP: step over" })

map("n", "<F11>", function()
  dap.step_into()
end, { desc = "DAP: step into" })

map("n", "<leader>dr", function()
  dap.repl.open()
end, { desc = "DAP: REPL" })

map("n", "<leader>dl", function()
  dap.run_last()
end, { desc = "DAP: run last" })

map("n", "<leader>du", function()
  dap_view.toggle()
end, { desc = "DAP: toggle UI" })

map({ "n", "v" }, "<leader>dw", function()
  dap_view.add_expr()
end, { desc = "DAP: add to watches" })

map({ "n", "v" }, "<leader>dk", function()
  dap_view.hover()
end, { desc = "DAP: peek value" })
