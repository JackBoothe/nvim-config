return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false, -- this plugin doesn't support lazy-loading
	build = ":TSUpdate", -- update parsers whenever the plugin updates
	config = function()
		-- Parsers to install (pick the languages you use)
		require("nvim-treesitter").install({
			"lua",
			"python",
			"bash",
			"javascript",
			"typescript",
			"json",
			"yaml",
			"toml",
			"markdown",
			"markdown_inline",
			"c",
			"rust",
			"html",
			"css",
			"java",
		})

		-- Turn on Tree-sitter highlighting and indentation when a file opens
		vim.api.nvim_create_autocmd("FileType", {
			callback = function()
				-- pcall skips quietly if there's no parser for this file type
				if pcall(vim.treesitter.start) then
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
