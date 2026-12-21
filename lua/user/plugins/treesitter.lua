 return {
  {
    "nvim-treesitter/nvim-treesitter",
    version = false,
    build = ":TSUpdate",

    opts = {
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },
      indent = { enable = true },
      incremental_selection = {
        enable = true,
      },
      ensure_installed = {
        "c",
        "rust",
        "lua",
        "luap",
        "luadoc",
        "bash",
        "json",
        "python",
        "yaml",
        "markdown",
        "markdown_inline",
        "typst",
        "vim",
        "html",
        "javascript",
      },
    },
  }
}
