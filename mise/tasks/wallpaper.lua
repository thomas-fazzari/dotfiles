#!/usr/bin/env -S nvim -l
--MISE description="Sets the desktop picture to an image of wallpapers/"
--USAGE arg "<file>"
local run_in_terminal = require "mise.lib.run_in_terminal"

local wallpaper = assert(vim.uv.fs_realpath("wallpapers/" .. assert(arg[1])), "no such wallpaper")
local script = ('tell application "Finder" to set desktop picture to (POSIX file "%s" as alias)'):format(wallpaper)
os.exit(run_in_terminal { "osascript", "-e", script } and 0 or 1)
