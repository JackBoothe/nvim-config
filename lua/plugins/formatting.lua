return {
  "stevearc/conform.nvim",
  event = "BufWritePre",   -- load just before a file is saved
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>cf",
      function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
      mode = { "n", "v" },
      desc = "Format file or selection",
    },
  },
  opts = {
    formatters_by_ft = {
      lua        = { "stylua" },
      python     = { "ruff_organize_imports", "ruff_format" },
      sh         = { "shfmt" },
      bash       = { "shfmt" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      html       = { "prettier" },
      css        = { "prettier" },
      json       = { "prettier" },
      markdown   = { "prettier" },
    },
    -- Format automatically every time you save
    format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
  },
}
