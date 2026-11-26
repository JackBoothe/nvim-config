return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPost", "BufWritePost", "InsertLeave" },
  config = function()
    local lint = require("lint")

    lint.linters_by_ft = {
      markdown = { "markdownlint" },
      -- add more as you need them, e.g.:
      -- javascript = { "eslint_d" },
      -- dockerfile = { "hadolint" },
    }

    -- Run the linter when a file opens, is saved, or you leave insert mode
    vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
      callback = function() lint.try_lint() end,
    })
  end,
}
