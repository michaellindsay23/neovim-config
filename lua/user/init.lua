local M = {}

function M.setup()
  require("user.matugen")
	require("user.config").setup()
	require("user.lazy")
end

return M
