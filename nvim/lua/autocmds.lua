local group = vim.api.nvim_create_augroup("config", { clear = true })
local function autocmd(event, opts)
  vim.api.nvim_create_autocmd(event, vim.tbl_extend("force", { group = group }, opts))
end

autocmd("ColorScheme", {
  callback = function()
    vim.api.nvim_set_hl(0, "YankHighlight", { bg = "#219fd5", fg = "#011627" })
  end,
})
autocmd("TextYankPost", {
  callback = function()
    vim.hl.on_yank { higroup = "YankHighlight", timeout = 250 }
  end,
})

-- See https://github.com/nvim-treesitter/nvim-treesitter/tree/main#highlighting
autocmd("FileType", {
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

autocmd({ "FocusGained", "BufEnter", "CursorHold", "TermLeave" }, {
  callback = function()
    if vim.fn.getcmdwintype() == "" then
      vim.cmd.checktime()
    end
  end,
})
autocmd("FileChangedShellPost", {
  callback = function(args)
    vim.notify("Reloaded " .. vim.fn.fnamemodify(args.file, ":."))
  end,
})

local autosave_delay_ms = 2000
local autosave_timers = {}

local function disk_mtime(buf)
  local stat = vim.uv.fs_stat(vim.api.nvim_buf_get_name(buf))
  return stat and stat.mtime.sec .. "." .. stat.mtime.nsec
end

autocmd({ "BufReadPost", "BufWritePost", "FileChangedShellPost" }, {
  callback = function(args)
    vim.b[args.buf].disk_mtime = disk_mtime(args.buf)
  end,
})

local function autosave(buf, format)
  if
    not vim.api.nvim_buf_is_valid(buf)
    or not vim.bo[buf].modified
    or vim.bo[buf].buftype ~= ""
    or vim.api.nvim_buf_get_name(buf) == ""
  then
    return
  end

  if vim.b[buf].disk_mtime and disk_mtime(buf) ~= vim.b[buf].disk_mtime then
    vim.schedule(function()
      vim.cmd.checktime(buf)
    end)
    return
  end

  vim.b[buf].skip_format = not format
  vim.api.nvim_buf_call(buf, function()
    vim.cmd "silent! update"
  end)
  vim.b[buf].skip_format = false
end

autocmd({ "InsertLeave", "TextChanged" }, {
  callback = function(args)
    local timer = autosave_timers[args.buf]
    if timer then
      timer:stop()
    else
      timer = assert(vim.uv.new_timer())
      autosave_timers[args.buf] = timer
    end
    timer:start(
      autosave_delay_ms,
      0,
      vim.schedule_wrap(function()
        if vim.fn.mode() ~= "i" then
          autosave(args.buf, false)
        end
      end)
    )
  end,
})
autocmd({ "BufLeave", "FocusLost" }, {
  nested = true,
  callback = function(args)
    autosave(args.buf, true)
  end,
})
autocmd("BufWipeout", {
  callback = function(args)
    local timer = autosave_timers[args.buf]
    if timer then
      timer:close()
      autosave_timers[args.buf] = nil
    end
  end,
})

vim.filetype.add {
  extension = { fs = "fsharp", fsi = "fsharp", mdx = "markdown" },
}
