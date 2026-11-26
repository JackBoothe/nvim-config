return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",          -- UI components
    "nvim-tree/nvim-web-devicons",   -- file icons
  },
  lazy = false,   -- neo-tree handles its own lazy-loading
  keys = {
    { "<leader>e", "<cmd>Neotree toggle reveal<cr>", desc = "Toggle file explorer" },
  },
  opts = {
    filesystem = {
      follow_current_file = { enabled = true },  -- highlight the file you're editing
      filtered_items = {
        hide_dotfiles = false,   -- show files like .gitignore
      },
    },
  },
}
