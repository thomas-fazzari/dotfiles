return {
  settings = {
    yaml = {
      -- See https://github.com/b0o/SchemaStore.nvim#yaml
      schemaStore = { enable = false, url = "" },
      schemas = require("schemastore").yaml.schemas(),
    },
  },
}
