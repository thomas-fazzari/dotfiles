local dotfiles = vim.fs.dirname(vim.fn.resolve(vim.fn.stdpath "config"))

return {
  settings = { emmylua = {} },
  on_init = function(client)
    local root = client.workspace_folders and client.workspace_folders[1].name
    if root and root ~= dotfiles then
      for _, file in ipairs { ".emmyrc.json", ".emmyrc.lua", ".luarc.json", ".luarc.jsonc" } do
        if vim.uv.fs_stat(root .. "/" .. file) then
          return
        end
      end
    end

    client.config.settings.emmylua = vim.tbl_deep_extend("force", client.config.settings.emmylua, {
      runtime = {
        version = "LuaJIT",
        requirePattern = { "lua/?.lua", "lua/?/init.lua", "?.lua", "?/init.lua" },
      },
      workspace = {
        library = vim.list_extend(
          { vim.env.VIMRUNTIME },
          vim.fn.glob(vim.fn.stdpath "data" .. "/lazy/*/lua", false, true)
        ),
      },
    })
  end,
}
