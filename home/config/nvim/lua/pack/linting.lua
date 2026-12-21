-- ┎──────────────────────────────────────────────────┬────────────────────────┐
-- ┃  nvim-lint                                      │  linting              │
-- ┠──────────────────────────────────────────────────┴────────────────────────┤
-- ┃  Asynchronous linter                                                     │
-- ┖───────────────────────────────────────────────────────────────────────────┘
-- Shell scripts are linted by bashls, which runs ShellCheck itself
Config.on_filetype("sql", function()
  vim.pack.add({ "https://github.com/mfussenegger/nvim-lint" })

  require("lint").linters_by_ft = {
    sql = { "sqlfluff" },
  }

  Config.autocmd(
    "BufWritePost",
    "*",
    function() require("lint").try_lint() end,
    "Lint on save"
  )
end)
