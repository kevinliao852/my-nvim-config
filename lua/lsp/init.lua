return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		"SmiteshP/nvim-navic",
		"mfussenegger/nvim-jdtls",
	},
	config = function()
		require("config.lsp").setup()

		vim.lsp.enable({
			"clangd",
			"rust_analyzer",
			"pyright",
			"ruff",
			"ts_ls",
			"gopls",
			"tailwindcss",
			"lua_ls",
		})
	end,
}
