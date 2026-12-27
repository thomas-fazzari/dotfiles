#!/usr/bin/env -S nvim -l
--MISE description="Lints the Lua and fish files, then the agents repository"
local run_in_terminal = require "mise.lib.run_in_terminal"

local lua_dirs = { "nvim", "vscode", "mise" }

local plugins = vim.tbl_filter(function(dir)
  return not vim.uv.fs_stat(dir .. "/luassert")
end, vim.fn.glob(vim.fn.stdpath "data" .. "/lazy/*/lua", false, true))
local plugins_config = vim.fn.tempname() .. ".json"
local file = assert(io.open(plugins_config, "w"))
file:write(vim.json.encode { workspace = { library = plugins } })
file:close()

local ok = run_in_terminal(vim.list_extend({ "stylua", "--check" }, lua_dirs))
ok = run_in_terminal { "emmylua_check", "-c", ".emmyrc.json", "--warnings-as-errors", "-i", "nvim/**", "." } and ok
ok = run_in_terminal { "emmylua_check", "-c", ".emmyrc.json", "-c", plugins_config, "--severity", "error", "nvim" }
  and ok
os.remove(plugins_config)
for _, fish in ipairs(vim.fn.glob("terminal/fish/**/*.fish", false, true)) do
  ok = run_in_terminal { "fish", "-n", fish } and ok
end
ok = run_in_terminal { "mise", "-C", vim.fs.normalize "~/Dev/agents", "run", "lint" } and ok
os.exit(ok and 0 or 1)
