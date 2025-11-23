vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files)
vim.keymap.set("n", "<leader>fs", builtin.grep_string)
local keymap = vim.keymap.set

-- Harpoon (you can expand this later with require("harpoon"))
-- Example minimal toggle (if you've set it up fully later):
-- keymap("n", "<leader>ha", function() require("harpoon.mark").add_file() end)
-- keymap("n", "<leader>hh", function() require("harpoon.ui").toggle_quick_menu() end)

-- UndoTree
keymap("n", "<leader>u", vim.cmd.UndotreeToggle)

-- Fugitive
keymap("n", "<leader>gs", vim.cmd.Git)

local keymap = vim.keymap.set

-- Basic example from earlier for file explorer:
keymap("n", "<leader>pv", vim.cmd.Ex)

-- Move highlighted blocks of code
keymap("v", "J", ":m '>+1<CR>gv=gv")
keymap("v", "K", ":m '<-2<CR>gv=gv")

-- Join lines but keep cursor
keymap("n", "J", "mzJ`z")

-- Centered half-page jumps
keymap("n", "<C-d>", "<C-d>zz")
keymap("n", "<C-u>", "<C-u>zz")

-- Centered search
keymap("n", "n", "nzzzv")
keymap("n", "N", "Nzzzv")

-- Yank to system clipboard
keymap({ "n", "v" }, "<leader>y", '"+y')

-- Delete to void register
keymap({ "n", "v" }, "<leader>d", '"_d')

-- Make current file executable
keymap("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

local builtin = require("telescope.builtin")
keymap("n", "<leader>ff", builtin.find_files)
keymap("n", "<leader>fs", builtin.grep_string)

