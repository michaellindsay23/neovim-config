local M = {}

function M.setup()
  require("user.matugen")
	require("user.lazy")
	require("user.config").setup()
end

return M
