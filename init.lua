vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")

require("config.lazy")

vim.keymap.set("n", "<leader>R", function()
	vim.cmd("wall") -- save all files first
	vim.cmd("split | terminal ./gradlew lwjgl3:run")
end, { desc = "Run libGDX game (Gradle)" })
