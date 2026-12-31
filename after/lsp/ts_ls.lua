return {
	on_init = function(client)
		-- Leave formatting to none-ls without replacing the server's on_attach.
		client.server_capabilities.documentFormattingProvider = false
		client.server_capabilities.documentRangeFormattingProvider = false
	end,
}
