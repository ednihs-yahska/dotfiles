local opt = vim.opt

opt.number = true
opt.relativenumber = true

opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

opt.wrap = false
opt.termguicolors = true

-- Example: faster update
opt.updatetime = 50

vim.cmd("colorscheme rose-pine")
vim.g.rose_pine_disable_background = true

