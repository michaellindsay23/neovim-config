 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#141312',
    base01 = '#201f1e',
    base02 = '#2b2a28',
    base03 = '#949086',
    base04 = '#cbc6bb',
    base05 = '#e6e2df',
    base06 = '#e6e2df',
    base07 = '#e6e2df',
    base08 = '#ffb4ab',
    base09 = '#e8f1e1',
    base0A = '#cbc6bc',
    base0B = '#f5eed7',
    base0C = '#c0c9ba',
    base0D = '#ccc7b1',
    base0E = '#cbc6bc',
    base0F = '#e7e2d7',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e6e2df',          bg = '#141312' })
  hi('TelescopeBorder',         { fg = '#949086',             bg = '#141312' })
  hi('TelescopePromptNormal',   { fg = '#e6e2df',          bg = '#141312' })
  hi('TelescopePromptBorder',   { fg = '#949086',             bg = '#141312' })
  hi('TelescopePromptPrefix',   { fg = '#f5eed7',             bg = '#141312' })
  hi('TelescopePromptCounter',  { fg = '#cbc6bb',  bg = '#141312' })
  hi('TelescopePromptTitle',    { fg = '#141312',             bg = '#f5eed7' })
  hi('TelescopePreviewTitle',   { fg = '#141312',             bg = '#cbc6bc' })
  hi('TelescopeResultsTitle',   { fg = '#141312',             bg = '#e8f1e1' })
  hi('TelescopeSelection',      { fg = '#e6e2df',          bg = '#2b2a28' })
  hi('TelescopeSelectionCaret', { fg = '#f5eed7',             bg = '#2b2a28' })
  hi('TelescopeMatching',       { fg = '#f5eed7',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e6e2df',          bg = '#141312' })
  hi('MiniPickBorder',         { fg = '#949086',             bg = '#141312' })
  hi('MiniPickPrompt',   { fg = '#e6e2df',          bg = '#141312' })
  hi('MiniPickPromptPrefix',   { fg = '#f5eed7',             bg = '#141312' })
  hi('MiniPickBorderText',    { fg = '#141312',             bg = '#f5eed7' })
  hi('MiniPickMatchCurrent',      { fg = '#e6e2df',          bg = '#2b2a28' })
  hi('MiniPickPromptCaret', { fg = '#f5eed7',             bg = '#2b2a28' })
  hi('MiniPickMatchRanges',       { fg = '#f5eed7',             bold = true })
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
