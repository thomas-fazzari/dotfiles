#!/usr/bin/env -S nvim -l
--MISE description="Installs the T3 Code managed policy (telemetry off, T3 Connect allowed), then restart T3 Code"
local run_in_terminal = require "mise.lib.run_in_terminal"

local dir = "/Library/Application Support/T3Code"
local ok = run_in_terminal { "sudo", "install", "-d", "-m", "755", dir }
  and run_in_terminal {
    "sudo",
    "install",
    "-o",
    "root",
    "-g",
    "wheel",
    "-m",
    "644",
    "macos/t3code/policy.json",
    dir .. "/policy.json",
  }
os.exit(ok and 0 or 1)
