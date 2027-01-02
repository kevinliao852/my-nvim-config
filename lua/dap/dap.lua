return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"leoluz/nvim-dap-go",
		"mfussenegger/nvim-dap-python",
	},
	config = function()
		-- C++ (CodeLLDB)
		local dap = require("dap")
		dap.adapters.codelldb = {
			type = "executable",
			command = "codelldb",
		}
		dap.configurations.cpp = {
			{
				name = "C++: Launch (CodeLLDB)",
				type = "codelldb",
				request = "launch",
				cwd = "${workspaceFolder}",
				program = function()
					local path = vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
					if vim.fn.executable(path) ~= 1 then
						vim.notify("Select an executable file", vim.log.levels.WARN)
						return dap.ABORT
					end
					return path
				end,
			},
		}

		-- python dap setup
		require("dap-python").setup("python3")
		require("dap").adapters.python = {
			type = "executable",
			command = "python",
			args = { "-m", "debugpy.adapter" },
		}

		-- go dap setup
		require("dap-go").setup({
			-- Additional dap configurations can be added.

			-- dap_configurations accepts a list of tables where each entry
			-- represents a dap configuration. For more details do:
			-- :help dap-configuration
			dap_configurations = {

				{
					-- Must be "go" or it will be ignored by the plugin

					type = "go",
					name = "Attach remote",
					mode = "remote",
					request = "attach",
				},
			},
			-- delve configurations
			delve = {

				-- the path to the executable dlv which will be used for debugging.
				-- by default, this is the "dlv" executable on your PATH.

				path = "dlv",
				-- time to wait for delve to initialize the debug session.
				-- default to 20 seconds
				initialize_timeout_sec = 20,
				-- a string that defines the port to start delve debugger.
				-- default to string "${port}" which instructs nvim-dap
				-- to start the process in a random available port.
				-- if you set a port in your debug configuration, its value will be
				-- assigned dynamically.
				port = "${port}",
				-- additional args to pass to dlv
				args = {},
				-- the build flags that are passed to delve.
				-- defaults to empty string, but can be used to provide flags
				-- such as "-tags=unit" to make sure the test suite is

				-- compiled during debugging, for example.
				-- passing build flags using args is ineffective, as those are
				-- ignored by delve in dap mode.
				-- available ui interactive function to prompt for arguments get_arguments
				build_flags = {},
				-- whether the dlv process to be created detached or not. there is
				-- an issue on Windows where this needs to be set to false
				-- otherwise the dlv server creation will fail.
				-- available ui interactive function to prompt for build flags: get_build_flags
				detached = vim.fn.has("win32") == 0,
				-- the current working directory to run dlv from, if other than
				-- the current working directory.
				cwd = nil,
			},
			-- options related to running closest test
			tests = {

				-- enables verbosity when running the test.
				verbose = false,
			},
		})

		require("dap").adapters.delve = {
			type = "server",

			port = "${port}",
			executable = {
				command = "dlv",
				args = { "dap", "-l", "127.0.0.1:${port}" },
				-- add this if on windows, otherwise server won't open successfully
				-- detached = false
			},
		}

		-- https://github.com/go-delve/delve/blob/master/Documentation/usage/dlv_dap.md
		require("dap").configurations.go = {

			{
				type = "delve",
				name = "Debug",

				request = "launch",
				program = "${file}",
			},
			{
				type = "delve",
				name = "Debug test", -- configuration for debugging test files
				request = "launch",
				mode = "test",
				program = "${file}",
			},
			-- works with go.mod packages and sub packages

			{
				type = "delve",
				name = "Debug test (go.mod)",

				request = "launch",
				mode = "test",
				program = "./${relativeFileDirname}",
			},
			{
				type = "delve",
				name = "Debug test (go.mod) with args",
				program = "./${relativeFileDirname}",
				request = "launch",
				args = function()
					local argument_string = vim.fn.input("Program arguments: ")

					return vim.fn.split(argument_string, " ", true)
				end,
			},
		}
	end,
}
