local M = {}

function M.setup()
  require("user.config.keymaps")
	require("user.config.options")
  require("user.config.autocommands")
end

return M
