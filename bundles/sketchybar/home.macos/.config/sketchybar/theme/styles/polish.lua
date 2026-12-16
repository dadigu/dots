-- Classic's layout, refined: no borders, slightly rounder pills, dim
-- workspace numbers, and the focused workspace lifted (lighter fill, mauve
-- number, the same colour as the active-window border); a workspace showing
-- on another monitor gets a thin outline.
local c = require("theme.colors")

return {
  bar = { color = c.transparent, height = 38, blur = 30 },
  pill = { color = c.base, height = 28, radius = 10 },
  gap = 6,
  workspace = {
    gap = 6,
    icon = { color = c.dim, highlight = c.magenta },
    label = { color = c.grey, highlight = c.white },
    focused = { color = c.surface0 },
    visible = { border_color = c.surface1, border_width = 1 },
  },
}
