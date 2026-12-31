return {
	settings = {
		pyright = {
			disableOrganizeImports = vim.fn.executable("ruff") == 1,
		},
	},
}
