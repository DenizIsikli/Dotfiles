-- Linux (Debian)
vim.cmd("set runtimepath^=~/.config/nvim/lua/config")

require("config.directories")
require("config.keymaps")
require("config.lazy")
require("config.settings")
