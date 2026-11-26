return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = { style = "night" },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",   -- the repo is just called "nvim", so give it a clearer name
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha",   -- "latte" (light), "frappe", "macchiato" or "mocha" (darkest)
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")   -- this one is the active theme
    end,
  },
}
