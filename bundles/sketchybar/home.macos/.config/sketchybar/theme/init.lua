-- One import for everything visual: `local theme = require("theme")`.
-- The active style is the one-liner in theme/active.lua (`bin/style <name>`
-- switches it and reloads).
local colors = require("theme.colors")
local style = require("theme.styles." .. require("theme.active"))

local theme = {
  colors = colors,
  fonts = require("theme.fonts"),
  spacing = require("theme.spacing"),
  icons = require("theme.icons"),
  style = style,
}

-- Background props for a pill in the active style, with `extra` merged in.
function theme.pill(extra)
  local p = style.pill
  local bg = {
    color = p.color,
    border_color = p.border_color or colors.transparent,
    border_width = p.border_width or 0,
    height = p.height,
    corner_radius = p.radius,
  }
  for k, v in pairs(extra or {}) do
    bg[k] = v
  end
  return bg
end

return theme
