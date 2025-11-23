local lsp_zero = require("lsp-zero")

lsp_zero.preset("recommended")

-- Integrate Mason + Mason-LSPConfig
require("mason").setup({})
require("mason-lspconfig").setup({
    ensure_installed = {
        "eslint",
        "lua_ls",
        "rust_analyzer",
        "clangd"
    },
    handlers = {
        -- default handler (applies to every server)
        lsp_zero.default_setup,
        clangd = function()
            require("lspconfig").clangd.setup({
                cmd = { "clangd", "--background-index", "--clang-tidy" },
                capabilities = require("cmp_nvim_lsp").default_capabilities(),
            })
        end,
    },
})

-- Keymaps when LSP attaches
lsp_zero.on_attach(function(client, bufnr)
    local opts = { buffer = bufnr, remap = false }
    local keymap = vim.keymap.set

    keymap("n", "gd", vim.lsp.buf.definition, opts)
    keymap("n", "K", vim.lsp.buf.hover, opts)
    keymap("n", "<leader>rn", vim.lsp.buf.rename, opts)
    keymap("n", "gr", vim.lsp.buf.references, opts)
end)

-- (Optional) diagnostics look
vim.diagnostic.config({
  virtual_text = true,
})

