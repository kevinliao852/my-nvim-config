require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")

-- Load the bundled undo tree after lazy.nvim resets the runtime path.
vim.cmd("packadd nvim.undotree")
