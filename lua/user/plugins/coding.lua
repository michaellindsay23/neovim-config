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

        list = {
          selection = {
            preselect = true,
          },
        }
      },

      keymap = {
        preset = "enter",
        ["<Tab>"] = { "select_next", "fallback" },
        ["<S-Tab>"] = { "select_prev", "fallback" },
        ["<Up>"] = { },
        ["<Down>"] = { },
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
