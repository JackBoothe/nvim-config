return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		on_attach = function(bufnr)
			local gs = require("gitsigns")
			local map = function(mode, keys, fn, desc)
				vim.keymap.set(mode, keys, fn, { buffer = bufnr, desc = desc })
			end

			-- Jump between changes ("hunks")
			map("n", "]h", function()
				gs.nav_hunk("next")
			end, "Next change")
			map("n", "[h", function()
				gs.nav_hunk("prev")
			end, "Previous change")

			-- Work with the change under the cursor
			map("n", "<leader>gp", gs.preview_hunk, "Preview change")
			map("n", "<leader>gs", gs.stage_hunk, "Stage change")
			map("n", "<leader>gr", gs.reset_hunk, "Undo change (reset)")
			map("n", "<leader>gS", gs.stage_buffer, "Stage whole file")

			-- Blame and diff
			map("n", "<leader>gb", function()
				gs.blame_line({ full = true })
			end, "Blame line")
			map("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle inline blame")
			map("n", "<leader>gd", gs.diffthis, "Diff against last commit")
		end,
	},
}
