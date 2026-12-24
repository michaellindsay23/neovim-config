return {
  {
    "stevearc/conform.nvim",
    dependencies = { "mason.nvim" },
    keys = {
      {
        "<leader>W",
        function()
          local cf = require("conform")
          cf.format({
            lsp_fallback = false,
            timeout = 1000,
          })
          vim.cmd([[w!]])
        end,
        desc = "Format and save",
      },
    },
  },
}
