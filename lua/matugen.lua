 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#141314',
    base01 = '#201f21',
    base02 = '#2b2a2b',
    base03 = '#928f96',
    base04 = '#c9c5cd',
    base05 = '#e5e1e3',
    base06 = '#e5e1e3',
    base07 = '#e5e1e3',
    base08 = '#ffb4ab',
    base09 = '#ddbecd',
    base0A = '#c9c5cf',
    base0B = '#c8c4da',
    base0C = '#ddbecd',
    base0D = '#c8c4da',
    base0E = '#c9c5cf',
    base0F = '#e5e1eb',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e5e1e3',          bg = '#141314' })
  hi('TelescopeBorder',         { fg = '#928f96',             bg = '#141314' })
  hi('TelescopePromptNormal',   { fg = '#e5e1e3',          bg = '#141314' })
  hi('TelescopePromptBorder',   { fg = '#928f96',             bg = '#141314' })
  hi('TelescopePromptPrefix',   { fg = '#c8c4da',             bg = '#141314' })
  hi('TelescopePromptCounter',  { fg = '#c9c5cd',  bg = '#141314' })
  hi('TelescopePromptTitle',    { fg = '#141314',             bg = '#c8c4da' })
  hi('TelescopePreviewTitle',   { fg = '#141314',             bg = '#c9c5cf' })
  hi('TelescopeResultsTitle',   { fg = '#141314',             bg = '#ddbecd' })
  hi('TelescopeSelection',      { fg = '#e5e1e3',          bg = '#2b2a2b' })
  hi('TelescopeSelectionCaret', { fg = '#c8c4da',             bg = '#2b2a2b' })
  hi('TelescopeMatching',       { fg = '#c8c4da',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e5e1e3',          bg = '#141314' })
  hi('MiniPickBorder',         { fg = '#928f96',             bg = '#141314' })
  hi('MiniPickPrompt',   { fg = '#e5e1e3',          bg = '#141314' })
  hi('MiniPickPromptPrefix',   { fg = '#c8c4da',             bg = '#141314' })
  hi('MiniPickBorderText',    { fg = '#141314',             bg = '#c8c4da' })
  hi('MiniPickMatchCurrent',      { fg = '#e5e1e3',          bg = '#2b2a2b' })
  hi('MiniPickPromptCaret', { fg = '#c8c4da',             bg = '#2b2a2b' })
  hi('MiniPickMatchRanges',       { fg = '#c8c4da',             bold = true })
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
