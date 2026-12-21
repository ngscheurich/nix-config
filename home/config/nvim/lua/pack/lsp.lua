-- ┎──────────────────────────────────────────────────┬────────────────────────┐
-- ┃  nvim-lspconfig                                 │  lsp                  │
-- ┠──────────────────────────────────────────────────┴────────────────────────┤
-- ┃  Language server configuration recipes for the LSP client                │
-- ┖───────────────────────────────────────────────────────────────────────────┘
Config.later(function()
  vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig",
    -- Catalog that matches common JSON files to their schemas
    "https://github.com/b0o/SchemaStore.nvim",
  })

  vim.lsp.config("jsonls", {
    settings = {
      json = {
        schemas = require("schemastore").json.schemas(),
        -- Any JSON settings turn validation off unless it's enabled here
        validate = { enable = true },
      },
    },
  })

  vim.lsp.enable({
    "bashls",
    "expert",
    "fish_lsp",
    "gleam",
    "gopls",
    "jsonls",
    "just",
    "lua_ls",
    "nixd",
    "pyright",
    "ruff",
    "ts_ls",
  })
end)
