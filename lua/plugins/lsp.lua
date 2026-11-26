return {
	"mason-org/mason-lspconfig.nvim",
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"neovim/nvim-lspconfig",
	},
	opts = {
		-- Language servers Mason installs automatically
		ensure_installed = { "lua_ls", "pyright", "ruff", "bashls", "jdtls" },
	},
	config = function(_, opts)
		-- ── Server settings (set these BEFORE mason-lspconfig enables the servers) ──

		-- Lua: stop warnings about the global "vim" in your config files
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = { diagnostics = { globals = { "vim" } } },
			},
		})

		-- Java: jdtls itself runs on Java 27 (it needs 25+),
		-- but your code is checked as Java 17
		local jdtls_java = "/usr/lib/jvm/java-27-openjdk" -- the Java jdtls runs on
		local project_java = "/usr/lib/jvm/java-17-openjdk" -- the Java your code targets

		vim.lsp.config("jdtls", {
			cmd_env = {
				JAVA_HOME = jdtls_java,
				PATH = jdtls_java .. "/bin:" .. vim.env.PATH,
			},
			settings = {
				java = {
					configuration = {
						runtimes = {
							{ name = "JavaSE-17", path = project_java, default = true },
						},
					},
				},
			},
		})

		-- ── Start Mason + enable every installed server ──
		require("mason-lspconfig").setup(opts)

		-- ── Diagnostics: show errors inline at the end of the line ──
		vim.diagnostic.config({ virtual_text = true })

		-- ── Extra keymaps when a server attaches to a file ──
		vim.api.nvim_create_autocmd("LspAttach", {
			callback = function(args)
				local map = function(keys, fn, desc)
					vim.keymap.set("n", keys, fn, { buffer = args.buf, desc = desc })
				end
				map("gd", vim.lsp.buf.definition, "Go to definition")
				map("grr", "<cmd>Telescope lsp_references<cr>", "References (Telescope)")
			end,
		})
	end,
}
