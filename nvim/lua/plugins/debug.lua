return {
  {
    "mfussenegger/nvim-dap",
    ft = { "cs", "fsharp" },
    keys = { "<F5>", "<F9>" },
    dependencies = {
      { "igorlfs/nvim-dap-view", version = "1.*" },
    },
    config = function()
      require "configs.dap"
    end,
  },

  {
    "nvim-neotest/neotest",
    ft = { "cs", "fsharp" },
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nsidorenco/neotest-vstest",
    },
    config = function()
      require "configs.neotest"
    end,
  },
}
