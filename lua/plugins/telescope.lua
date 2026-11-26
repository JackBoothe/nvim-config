return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope-ui-select.nvim", -- Telescope dropdown for code actions etc.
	},
	lazy = false, -- load at startup so ui-select can take over menus
	keys = {
		{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
		{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Search text in files" },
		{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Open buffers" },
		{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Search help" },
		{ "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
		{ "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Search keymaps" },
	},
	config = function()
		local telescope = require("telescope")
		telescope.setup({
			extensions = {
				["ui-select"] = require("telescope.themes").get_dropdown(),
			},
		})
		telescope.load_extension("ui-select")
	end,
}
