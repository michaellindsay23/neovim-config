-- Referenced https://github.com/jdhao/nvim-config/blob/97100207c29aeb855feb9ed48cbc279fe707374c/lua/options.lua#L79

-- Tabbing settings
vim.o.tabstop = 2 -- Number of visual spaces per TAB
vim.o.softtabstop = 2 -- Number of spaces in tab when editing
vim.o.shiftwidth = 2 -- Number of spaces to use for autoindent
vim.o.expandtab = true -- Expand tab to spaces so that tabs are spaces

-- Break line at predefined characters
vim.o.linebreak = true

-- Character to show before the lines that have been soft-wrapped
vim.o.showbreak = "↪"

-- Show line numbers
vim.o.number = true

-- Auto indent lines
vim.o.autoindent = true
