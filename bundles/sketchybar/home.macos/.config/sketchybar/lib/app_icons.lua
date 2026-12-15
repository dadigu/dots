-- App name → sketchybar-app-font glyph, upstream map plus local overrides.
local map = require("vendor.app_icons")
for app, glyph in pairs(require("vendor.app_icons_local")) do
  map[app] = glyph
end

local M = {}

function M.lookup(app)
  return map[app] or map["Default"]
end

-- Concatenated glyphs for a list of app names.
function M.line(apps)
  local out = {}
  for _, app in ipairs(apps) do
    out[#out + 1] = M.lookup(app)
  end
  return table.concat(out)
end

return M
