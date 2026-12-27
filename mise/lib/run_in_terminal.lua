return function(cmd)
  local quoted = vim.tbl_map(function(word)
    return "'" .. word:gsub("'", [['\'']]) .. "'"
  end, cmd)
  return os.execute(table.concat(quoted, " ")) == 0
end
