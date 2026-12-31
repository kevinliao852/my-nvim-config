return {
	"olimorris/codecompanion.nvim",
	opts = {},
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	config = function()
		require("codecompanion").setup({
			prompt_library = {
				markdown = {
					dirs = {
						vim.fn.expand("~/.config/nvim/prompts"),
					},
				},
				["Simple Explain"] = {
					interaction = "inline",
					description = "Explain selected code in plain language",
					opts = {
						alias = "simple-explain",
						auto_submit = true,
						is_slash_cmd = false,
						index = 2,
						modes = { "v" },
						stop_context_insertion = true,
					},
					prompts = {
						{
							role = "system",
							content = "Explain the selected code clearly and concisely in plain language. Focus on what it does, how it works, and any important behavior or edge cases. Avoid jargon unless it is necessary.",
						},
						{
							role = "user",
							content = function(context)
								return "Please explain this code from buffer "
									.. context.bufnr
									.. ":\n\n```"
									.. context.filetype
									.. "\n"
									.. context.code
									.. "\n```"
							end,
						},
					},
				},
				["Text Diagram Explain"] = {
					interaction = "chat",
					description = "Explain typed text with a text diagram",
					opts = {
						alias = "text-diagram",
						auto_submit = true,
						is_slash_cmd = true,
						index = 3,
					},
					prompts = {
						{
							role = "user",
							content = "Explain the user's text using a clear text diagram first, then a concise explanation. Use plain ASCII characters only. Show the flow, key data structures, or control paths when helpful. Keep the diagram simple and easy to scan.",
						},
					},
				},
			},
			skills = {
				dirs = {
					"~/.config/codecompanion/skills",
					".codecompanion/skills",
					"~/.agents/skills",
					"~/.claude/skills",
					".claude/skills",
					"~/.codex/skills",
				},
			},
			extensions = {
				-- mcphub = {
				-- 	callback = "mcphub.extensions.codecompanion",
				-- 	opts = {
				-- 		show_result_in_chat = true, -- Show mcp tool results in chat
				-- 		make_vars = true, -- Convert resources to #variables
				-- 		make_slash_commands = true, -- Add prompts as /slash commands
				-- 	},
				-- },
			},
			strategies = {
				chat = {
					adapter = {
						name = "ollama",
						model = "qwen3.5:9b",
					},
				},
				inline = {
					adapter = {
						name = "ollama",
						model = "qwen3:8b",
					},
				},
				cmd = {
					adapter = {
						name = "ollama",
						model = "qwen3:8b",
					},
				},
			},
			adapters = {
				acp = {
					codex = function()
						return require("codecompanion.adapters").extend("codex", {
							defaults = {
								auth_method = "chat-gpt", -- "openai-api-key"|"codex-api-key"|"chatgpt"
							},
						})
					end,
				},
			},
			http = {
				adapters = {
					-- llama3 = function()
					-- 	return require("codecompanion.adapters").extend("ollama", {
					-- 		name = "llama3",
					-- 		schema = {
					-- 			model = {
					-- 				default = "gpt-oss:latest",
					-- 			},
					-- 			num_ctx = {
					-- 				default = 16384,
					-- 			},
					-- 			num_predict = {
					-- 				default = -1,
					-- 			},
					-- 		},
					-- 	})
					-- end,
				},
			},
		})
	end,
}
