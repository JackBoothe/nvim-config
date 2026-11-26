return {
	"kdheepak/lazygit.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	cmd = { "LazyGit", "LazyGitCurrentFile", "LazyGitLog" },
	keys = {
		{ "<leader>gg", "<cmd>LazyGit<cr>", desc = "Open LazyGit" },
		{ "<leader>gl", "<cmd>LazyGitLog<cr>", desc = "Git log" },
	},
}
