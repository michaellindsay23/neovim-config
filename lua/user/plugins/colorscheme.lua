local M = {}

local function apply_transparency()
  local groups = {
    "Normal",
    "NormalNC",
    "NormalFloat",
    "FloatBorder",
    "SignColumn",
    "EndOfBuffer",
    "MsgArea",
    "LineNr",
    "FoldColumn",
    "StatusLine",
    "StatusLineNC",
  }

  for _, group in ipairs(groups) do
    vim.api.nvim_set_hl(0, group, { bg = "none", ctermbg = "none" })
  end
end

local function load_theme()
  -- prevent base16-colorscheme from coloring plugin backgrounds
  require("base16-colorscheme").with_config({
    telescope = false,
    cmp = false,
    notify = false,
    indentblankline = false,
  })

  -- Execute the Noctalia-generated file
  local theme_path = vim.fn.expand("~/.config/nvim/lua/matugen.lua")
  if vim.fn.filereadable(theme_path) == 1 then
    dofile(theme_path)
  end

  -- Hook lualine to update its colorscheme
  if package.loaded["lualine"] then
    setup_lualine()
  end

  -- Strip the solid background colors
  apply_transparency()
end

-- Apply on startup
load_theme()

return M
