-- Projects with their own .emmyrc.* or .luarc.* config keep it, anything else gets the Neovim settings
return {
  settings = { emmylua = {} },
  on_init = function(client)
    local root = client.workspace_folders and client.workspace_folders[1].name
    if root then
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
      -- The runtime and the lua/ dir of every lazy.nvim plugin, so require() resolves their modules
      workspace = {
        library = vim.list_extend(
          { vim.env.VIMRUNTIME },
          vim.fn.glob(vim.fn.stdpath "data" .. "/lazy/*/lua", false, true)
        ),
      },
    })
  end,
}
