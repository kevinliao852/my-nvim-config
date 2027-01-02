return {
	settings = {
		gopls = {
			codelenses = {
				vulncheck = true,
				generate = true,
				gc_details = true,
			},
			hints = {
				compositeLiteralFields = true,
				constantValues = true,
				parameterNames = true,
				assignVariableTypes = true,
			},
		},
	},
	on_init = function(client)
		-- Leave formatting to none-ls.
		client.server_capabilities.documentFormattingProvider = false
		client.server_capabilities.documentRangeFormattingProvider = false
	end,
}
