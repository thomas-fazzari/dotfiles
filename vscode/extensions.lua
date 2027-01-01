local csharp = {
  "ms-dotnettools.csdevkit",
  "ms-dotnettools.csharp",
  "ms-dotnettools.vscode-dotnet-runtime",
  "csharpier.csharpier-vscode",
  "microsoft-aspire.aspire-vscode",
}

local web = {
  "oven.bun-vscode",
  "stylelint.vscode-stylelint",
  "sporiley.css-auto-prefix",
  "vitest.explorer",
  "ms-playwright.playwright",
  "yoavbls.pretty-ts-errors",
}

return {
  base = {
    "vscodevim.vim",
    "tobias-z.vscode-harpoon",
    "sleistner.vscode-fileutils",
    "editorconfig.editorconfig",
    "usernamehw.errorlens",
    "vincesalvino.dark-plus-black",
    "pkief.material-icon-theme",
    "pkief.material-product-icons",
    "oxc.oxc-vscode",
    "redhat.vscode-yaml",
    "tombi-toml.tombi",
    "rvben.rumdl",
    "timonwong.shellcheck",
    "codezombiech.gitignore",
    "macabeus.vscode-fluent",
    "ms-vscode.powershell",
    "mechatroner.rainbow-csv",
    "qwtel.sqlite-viewer",
    "tomoki1207.pdf",
    "hverlin.mise-vscode",
    "ms-vscode-remote.remote-containers",
  },

  profiles = {
    ["csharp.devkit"] = csharp,
    ["csharp.fullstack"] = vim.list_extend(vim.list_extend({}, csharp), web),
  },
}
