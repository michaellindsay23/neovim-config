local map = vim.keymap.set
vim.g.mapleader = " "

-- Window navigation
map("n", "<M-Left>", "<C-w>h", { desc = "Go to left window" })
map("n", "<M-Down>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<M-Up>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<M-Right>", "<C-w>l", { desc = "Go to right window" })

-- Indenting
map("n", "<Tab>", ">>", { desc = "indent line" })
map("n", "<S-Tab>", "<<", { desc = "unindent line" })

-- Quitting
map("n", "<leader>q", ":q<Enter>", { desc = "quit" })
map("n", "<leader>wq", ":wq<Enter>", { desc = "write quit" })

-- Write
map("n", "<leader>ww", ":w<Enter>", { desc = "write" })

-- Terminal
map("n", "<leader>t", ":term<Enter>", { desc = "terminal" })
