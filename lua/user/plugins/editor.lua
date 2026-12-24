return {
  {
    "folke/which-key.nvim",
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = {
      extensions = { "neo-tree" },
      theme = "base16",
    },
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "mrbjarksen/neo-tree-diagnostics.nvim",
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    lazy = false, -- neo-tree will lazily load itself  
  },
}
