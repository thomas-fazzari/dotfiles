return {
  settings = {
    gopls = {
      gofumpt = true,
      staticcheck = true,
      semanticTokens = true,
    },
  },
  -- See https://go.dev/gopls/editor/vim#neovim-imports
  on_attach = function(client, bufnr)
    vim.api.nvim_create_autocmd("BufWritePre", {
      group = vim.api.nvim_create_augroup("gopls_organize_imports_" .. bufnr, {}),
      buffer = bufnr,
      callback = function()
        if vim.b[bufnr].skip_format then
          return
        end
        local params = vim.tbl_extend("force", vim.lsp.util.make_range_params(0, client.offset_encoding), {
          context = { only = { "source.organizeImports" }, diagnostics = {} },
        })
        local response = client:request_sync("textDocument/codeAction", params, 1000, bufnr)
        for _, action in ipairs(response and response.result or {}) do
          if action.edit then
            vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
          end
        end
      end,
    })
  end,
}
