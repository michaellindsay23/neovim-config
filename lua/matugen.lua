 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#111319',
    base01 = '#1d2025',
    base02 = '#272a30',
    base03 = '#8c919d',
    base04 = '#c2c6d3',
    base05 = '#e1e2e9',
    base06 = '#e1e2e9',
    base07 = '#e1e2e9',
    base08 = '#ffb4ab',
    base09 = '#f3aeff',
    base0A = '#b3c7ed',
    base0B = '#a8c8ff',
    base0C = '#f3aeff',
    base0D = '#a8c8ff',
    base0E = '#b3c7ed',
    base0F = '#d6e3ff',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e1e2e9',          bg = '#111319' })
  hi('TelescopeBorder',         { fg = '#8c919d',             bg = '#111319' })
  hi('TelescopePromptNormal',   { fg = '#e1e2e9',          bg = '#111319' })
  hi('TelescopePromptBorder',   { fg = '#8c919d',             bg = '#111319' })
  hi('TelescopePromptPrefix',   { fg = '#a8c8ff',             bg = '#111319' })
  hi('TelescopePromptCounter',  { fg = '#c2c6d3',  bg = '#111319' })
  hi('TelescopePromptTitle',    { fg = '#111319',             bg = '#a8c8ff' })
  hi('TelescopePreviewTitle',   { fg = '#111319',             bg = '#b3c7ed' })
  hi('TelescopeResultsTitle',   { fg = '#111319',             bg = '#f3aeff' })
  hi('TelescopeSelection',      { fg = '#e1e2e9',          bg = '#272a30' })
  hi('TelescopeSelectionCaret', { fg = '#a8c8ff',             bg = '#272a30' })
  hi('TelescopeMatching',       { fg = '#a8c8ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e1e2e9',          bg = '#111319' })
  hi('MiniPickBorder',         { fg = '#8c919d',             bg = '#111319' })
  hi('MiniPickPrompt',   { fg = '#e1e2e9',          bg = '#111319' })
  hi('MiniPickPromptPrefix',   { fg = '#a8c8ff',             bg = '#111319' })
  hi('MiniPickBorderText',    { fg = '#111319',             bg = '#a8c8ff' })
  hi('MiniPickMatchCurrent',      { fg = '#e1e2e9',          bg = '#272a30' })
  hi('MiniPickPromptCaret', { fg = '#a8c8ff',             bg = '#272a30' })
  hi('MiniPickMatchRanges',       { fg = '#a8c8ff',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
