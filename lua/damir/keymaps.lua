local map = vim.keymap.set

-- Clear search highlighting after using / or ?.
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Split window vertically
vim.keymap.set("n", "<leader>v", ":vsplit<CR>", { silent = true, desc = "Split window vertically" })

-- Open vertical terminal split
vim.keymap.set("n", "<leader>tv", ":vsplit | terminal<CR>", { silent = true, desc = "Open vertical terminal split" })

-- Open horizontal terminal split
vim.keymap.set("n", "<leader>th", ":split | terminal<CR>", { silent = true, desc = "Open horizontal terminal split" })

-- Easier exit from terminal mode using ESC
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { silent = true, desc = "Exit from terminal mode" })

-- Move to the split window on the left.
map("n", "<C-h>", "<C-w><C-h>", { desc = "Move to left window" })

-- Move to the split window below.
map("n", "<C-j>", "<C-w><C-j>", { desc = "Move to lower window" })

-- Move to the split window above.
map("n", "<C-k>", "<C-w><C-k>", { desc = "Move to upper window" })

-- Move to the split window on the right.
map("n", "<C-l>", "<C-w><C-l>", { desc = "Move to right window" })

-- Move the selected lines down and keep them selected.
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })

-- Move the selected lines up and keep them selected.
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Join the next line without moving the cursor away.
map("n", "J", "mzJ`z", { desc = "Join lines and keep cursor" })

-- Scroll half a page down and center the cursor.
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down centered" })

-- Scroll half a page up and center the cursor.
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up centered" })

-- Go to the next search result and center it.
map("n", "n", "nzzzv", { desc = "Next search result centered" })

-- Go to the previous search result and center it.
map("n", "N", "Nzzzv", { desc = "Previous search result centered" })

-- Yank selected text to the system clipboard.
map("v", "<leader>y", [["+y]], { desc = "Yank selection to system clipboard" })

-- Yank a motion or text object to the system clipboard.
map("n", "<leader>y", [["+y]], { desc = "Yank to system clipboard" })

-- Yank the current line to the system clipboard.
map("n", "<leader>Y", [["+Y]], { desc = "Yank line to system clipboard" })

-- Paste from the system clipboard after the cursor.
map("n", "<leader>p", [["+p]], { desc = "Paste from system clipboard after cursor" })

-- Paste from the system clipboard before the cursor.
map("n", "<leader>P", [["+P]], { desc = "Paste from system clipboard before cursor" })

-- Paste over a selection without replacing the default yank register.
map("x", "<leader>p", [["_dP]], { desc = "Paste without replacing register" })

-- Save the current file.
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })

-- Quit the current window.
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit window" })

-- Open the diagnostic float for the current line.
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

-- Go to the previous diagnostic.
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })

-- Go to the next diagnostic.
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

-- Put all diagnostics into the location list.
map("n", "<leader>dl", vim.diagnostic.setloclist, { desc = "Diagnostics location list" })
