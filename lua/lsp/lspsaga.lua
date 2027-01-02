return {
	"nvimdev/lspsaga.nvim",
	dependencies = { "onsails/lspkind.nvim" },
	config = function()
		require("lspsaga").setup({
			symbol_in_winbar = {
				enable = false,
			},
			use_saga_diagnostic_sign = true,
			lightbulb = {
				enable = true,
				sign_priority = 40,
				sign = true,
				virtual_text = false,
				debounce = 1000,
			},
			border_style = "round",
			ui = {
				lspkind = require("lspkind").presets.default,
				devicon = true,
				code_action = "A",
			},
		})
	end,
}
