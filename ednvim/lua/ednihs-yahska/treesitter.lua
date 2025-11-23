require("nvim-treesitter.configs").setup({
	ensure_installed = { "vim", "vimdoc", "lua", "javascript", "typescript", "cpp", "c" },
	highlight = {
		enable = true,
	},
	incremental_selection = {
		enable = true,
	},
})
