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
map("v", "<Tab>", ">", { desc = "indent line" })
map("v", "<S-Tab>", "<", { desc = "unindent line" })

-- Quitting
map("n", "<leader>q", "<cmd>q<CR>", { desc = "quit" })
map("n", "<leader>wq", "<cmd>wq<CR>", { desc = "write quit" })

-- Write
map("n", "<leader>ww", "<cmd>w<CR>", { desc = "write" })

-- Terminal
map("n", "<leader>t", "<cmd>term<CR>", { desc = "terminal" })
map("t", "<esc>", "<C-\\><C-n>", { desc = "escape terminal mode" })

-- Neotree
map("n", "<leader>n", "<cmd>Neotree<CR>", { desc = "Neotree" })
