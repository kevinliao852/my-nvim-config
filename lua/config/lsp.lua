local M = {}

function M.setup()
	vim.lsp.config("*", {
		capabilities = require("cmp_nvim_lsp").default_capabilities(),
	})

	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
		callback = function(event)
			local client = vim.lsp.get_client_by_id(event.data.client_id)
			if not client then
				return
			end

			local navic = require("nvim-navic")
			if
				client:supports_method("textDocument/documentSymbol", event.buf) and not navic.is_available(event.buf)
			then
				navic.attach(client, event.buf)
			end

			if client:supports_method("textDocument/codeLens", event.buf) then
				vim.lsp.codelens.enable(true, { bufnr = event.buf })
			end
		end,
	})
end

return M
