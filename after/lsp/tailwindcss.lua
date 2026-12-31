return {
	handlers = {
		["tailwindcss/getConfiguration"] = function(err, params, ctx)
			local client = vim.lsp.get_client_by_id(ctx.client_id)
			if not err and client and params then
				client:notify("tailwindcss/getConfigurationResponse", { _id = params._id })
			end
		end,
	},
}
