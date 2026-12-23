 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#161215',
    base01 = '#221f21',
    base02 = '#2d292b',
    base03 = '#998d95',
    base04 = '#d0c3cb',
    base05 = '#e9e0e4',
    base06 = '#e9e0e4',
    base07 = '#e9e0e4',
    base08 = '#ffb4ab',
    base09 = '#fbb5b4',
    base0A = '#d7c0d2',
    base0B = '#e5b9e0',
    base0C = '#fbb5b4',
    base0D = '#e5b9e0',
    base0E = '#d7c0d2',
    base0F = '#f3dcee',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e9e0e4',          bg = '#161215' })
  hi('TelescopeBorder',         { fg = '#998d95',             bg = '#161215' })
  hi('TelescopePromptNormal',   { fg = '#e9e0e4',          bg = '#161215' })
  hi('TelescopePromptBorder',   { fg = '#998d95',             bg = '#161215' })
  hi('TelescopePromptPrefix',   { fg = '#e5b9e0',             bg = '#161215' })
  hi('TelescopePromptCounter',  { fg = '#d0c3cb',  bg = '#161215' })
  hi('TelescopePromptTitle',    { fg = '#161215',             bg = '#e5b9e0' })
  hi('TelescopePreviewTitle',   { fg = '#161215',             bg = '#d7c0d2' })
  hi('TelescopeResultsTitle',   { fg = '#161215',             bg = '#fbb5b4' })
  hi('TelescopeSelection',      { fg = '#e9e0e4',          bg = '#2d292b' })
  hi('TelescopeSelectionCaret', { fg = '#e5b9e0',             bg = '#2d292b' })
  hi('TelescopeMatching',       { fg = '#e5b9e0',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e9e0e4',          bg = '#161215' })
  hi('MiniPickBorder',         { fg = '#998d95',             bg = '#161215' })
  hi('MiniPickPrompt',   { fg = '#e9e0e4',          bg = '#161215' })
  hi('MiniPickPromptPrefix',   { fg = '#e5b9e0',             bg = '#161215' })
  hi('MiniPickBorderText',    { fg = '#161215',             bg = '#e5b9e0' })
  hi('MiniPickMatchCurrent',      { fg = '#e9e0e4',          bg = '#2d292b' })
  hi('MiniPickPromptCaret', { fg = '#e5b9e0',             bg = '#2d292b' })
  hi('MiniPickMatchRanges',       { fg = '#e5b9e0',             bold = true })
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
