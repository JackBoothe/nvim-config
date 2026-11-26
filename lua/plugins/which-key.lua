return {
	"folke/which-key.nvim",
	event = "VeryLazy", -- load just after startup
	opts = {
		preset = "modern", -- popup style: "classic", "modern" or "helix"
		delay = 300, -- ms to wait before the popup appears
		spec = {
			-- Group names for your leader-key prefixes
			{ "<leader>f", group = "find (Telescope)" },
			{ "<leader>c", group = "code" },
			{ "<leader>g", group = "git" },
		},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Keymaps for this buffer",
		},
	},
}
