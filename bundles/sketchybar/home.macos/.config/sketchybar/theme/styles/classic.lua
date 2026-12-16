-- The original look: transparent bar, a solid pill per group, green number
-- on the focused workspace.
--
-- Style fields (every style has all of them):
--   bar        color, height, blur
--   pill       the look of every pill: color, height, radius, and optionally
--              border_color, border_width
--   gap        space between pills
--   workspace  gap, icon/label { color, highlight }, focused / visible
--              (background props merged into the pill when the workspace is
--              focused / showing on another monitor)
local c = require("theme.colors")

return {
  bar = { color = 0x0024273a, height = 38, blur = 30 },
  pill = { color = c.base, height = 28, radius = 9 },
  gap = 5,
  workspace = {
    gap = 5,
    icon = { color = c.white, highlight = c.green },
    label = { color = c.grey, highlight = c.white },
    visible = { border_color = c.surface1, border_width = 1 },
  },
}
