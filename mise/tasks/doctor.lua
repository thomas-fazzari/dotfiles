#!/usr/bin/env -S nvim -l
--MISE description="Checks dotfile links, app dependencies and mise tools"
local run_in_terminal = require "mise.lib.run_in_terminal"

local ok = run_in_terminal { "mise", "dot", "status", "--missing" }
ok = run_in_terminal { "mise", "run", "--skip-tools", "apps" } and ok
ok = run_in_terminal { "mise", "install", "--dry-run-code" } and ok
os.exit(ok and 0 or 1)
