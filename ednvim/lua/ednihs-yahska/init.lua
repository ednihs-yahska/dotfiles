-- ~/.config/ednvim/lua/ednihs-yahska/init.lua
vim.g.mapleader = " "
-- Ensure packer is available (if you installed it under ednvim’s data dir)
vim.cmd([[packadd packer.nvim]])

-- Load plugins definition
require("ednihs-yahska.plugins")

require("ednihs-yahska.set")
require("ednihs-yahska.remap")

vim.cmd("colorscheme rose-pine")

vim.g.rose_pine_disable_background = true

require("ednihs-yahska.treesitter")
require("ednihs-yahska.lsp")

