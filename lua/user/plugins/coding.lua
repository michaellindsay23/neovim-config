return {
  {
    "saghen/blink.cmp",

    dependencies = {
      "saghen/blink.lib",
      "rafamadriz/friendly-snippets",
    },

    build = function()
      require("blink.cmp").build():pwait()
    end,

    opts = {
      completion = {
        keyword = { range = "prefix" },

        selection = {
          preselect = true,
        },
      },

      keymap = {
        preset = "enter",
      },

      fuzzy = { implementation = "rust" },

      sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },
    },
  },

  {
    "folke/snacks.nvim",
  },

  {
    "folke/lazydev.nvim",

    opts = {
    	fuzzy = { implementaion = "prefer_rust_with_warning" },

      library = {
        { path = "snacks.nvim" },
      },
    },
  },

  {
    "echasnovski/mini.pairs",

    opts = {
      markdown = true,

      modes = { insert = true, command = true, terminal = false },
    },
  },
}
