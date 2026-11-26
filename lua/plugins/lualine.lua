return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	event = "VeryLazy", -- load just after startup
	opts = {
		options = {
			theme = "auto", -- matches your colour scheme (Catppuccin)
			globalstatus = true, -- one bar across the bottom, even with splits
		},
	},
}
