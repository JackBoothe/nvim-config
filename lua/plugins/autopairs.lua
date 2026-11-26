return {
	"windwp/nvim-autopairs",
	event = "InsertEnter",
	config = function()
		local npairs = require("nvim-autopairs")
		local Rule = require("nvim-autopairs.rule")
		local cond = require("nvim-autopairs.conds")

		npairs.setup({
			check_ts = true, -- uses Tree-sitter, e.g. no pairing inside strings/comments
		})

		-- Pair < > only straight after a word (generics), not in comparisons
		npairs.add_rule(
			Rule("<", ">", { "java", "typescript", "typescriptreact", "rust", "cpp", "c", "kotlin", "lua" })
				:with_pair(cond.before_regex("%a+:?:?$", 3))
				:with_move(function(opts)
					return opts.char == ">"
				end)
		)
	end,
}
