require("items.apple")

-- Workspaces come from AeroSpace (aerospace bundle); skipped when it isn't running.
local function process_running(pattern)
  local handle = io.popen("pgrep -ix " .. pattern .. " >/dev/null 2>&1; echo $?")
  if not handle then return false end
  local result = handle:read("*a")
  handle:close()
  return (result or ""):match("^0") ~= nil
end

if process_running("AeroSpace") then
  require("items.aerospace")
end

require("items.front_app")
require("items.widgets")
