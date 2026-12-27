local options = {
  formatters_by_ft = {
    bash = { "shfmt" },
    cs = { "csharpier" },
    css = { "oxfmt" },
    fish = { "fish_indent" },
    fsharp = { "fantomas" },
    go = { lsp_format = "prefer" },
    html = { "oxfmt" },
    javascript = { "oxfmt" },
    javascriptreact = { "oxfmt" },
    json = { "oxfmt" },
    jsonc = { "oxfmt" },
    lua = { "stylua" },
    less = { "oxfmt" },
    markdown = { "oxfmt" },
    perl = { "perltidy" },
    python = { "ruff_organize_imports", "ruff_format" },
    rust = { "rustfmt" },
    scss = { "oxfmt" },
    sh = { "shfmt" },
    svelte = { "oxfmt" },
    toml = { "oxfmt" },
    typescript = { "oxfmt" },
    typescriptreact = { "oxfmt" },
    typst = { "typstyle" },
    xml = { "csharpier" },
    yaml = { "oxfmt" },
  },

  format_on_save = function(bufnr)
    if vim.b[bufnr].skip_format then
      return nil
    end
    -- See https://github.com/stevearc/conform.nvim#setupopts
    return { timeout_ms = 2000 }
  end,
}

return options
